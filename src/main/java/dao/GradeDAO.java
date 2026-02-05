package dao;

import model.GradeBean;
import util.DatabaseUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO pour gérer les opérations CRUD sur les notes
 * Ne contient AUCUNE logique d'affichage (respecte MVC)
 */
public class GradeDAO {
    
    /**
     * Ajouter une note
     */
    public boolean addGrade(GradeBean grade) {
        String query = "INSERT INTO Grade (student_id, subject, score) VALUES (?, ?, ?)";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setInt(1, grade.getStudentId());
            pstmt.setString(2, grade.getSubject());
            pstmt.setDouble(3, grade.getScore());
            
            int rowsAffected = pstmt.executeUpdate();
            
            if (rowsAffected > 0) {
                // Récupérer l'ID généré
                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    grade.setId(rs.getInt(1));
                }
                return true;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    /**
     * Récupérer toutes les notes
     */
    public List<GradeBean> getAllGrades() {
        List<GradeBean> grades = new ArrayList<>();
        String query = "SELECT * FROM Grade ORDER BY student_id, subject";
        
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                GradeBean grade = new GradeBean(
                    rs.getInt("id"),
                    rs.getInt("student_id"),
                    rs.getString("subject"),
                    rs.getDouble("score")
                );
                grades.add(grade);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return grades;
    }
    
    /**
     * Récupérer toutes les notes d'un étudiant
     */
    public List<GradeBean> getGradesByStudentId(int studentId) {
        List<GradeBean> grades = new ArrayList<>();
        String query = "SELECT * FROM Grade WHERE student_id = ? ORDER BY subject";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                GradeBean grade = new GradeBean(
                    rs.getInt("id"),
                    rs.getInt("student_id"),
                    rs.getString("subject"),
                    rs.getDouble("score")
                );
                grades.add(grade);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return grades;
    }
    
    /**
     * Récupérer une note par ID
     */
    public GradeBean getGradeById(int id) {
        String query = "SELECT * FROM Grade WHERE id = ?";
        GradeBean grade = null;
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                grade = new GradeBean(
                    rs.getInt("id"),
                    rs.getInt("student_id"),
                    rs.getString("subject"),
                    rs.getDouble("score")
                );
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return grade;
    }
    
    /**
     * Mettre à jour une note
     */
    public boolean updateGrade(GradeBean grade) {
        String query = "UPDATE Grade SET student_id = ?, subject = ?, score = ? WHERE id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, grade.getStudentId());
            pstmt.setString(2, grade.getSubject());
            pstmt.setDouble(3, grade.getScore());
            pstmt.setInt(4, grade.getId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    /**
     * Supprimer une note
     */
    public boolean deleteGrade(int id) {
        String query = "DELETE FROM Grade WHERE id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    /**
     * Calculer la moyenne d'un étudiant
     */
    public double calculateStudentAverage(int studentId) {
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
     * Obtenir le nombre de notes d'un étudiant
     */
    public int getGradeCountByStudent(int studentId) {
        String query = "SELECT COUNT(*) FROM Grade WHERE student_id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
    
    /**
     * Vérifier si un étudiant a déjà une note pour une matière
     */
    public boolean gradeExistsForSubject(int studentId, String subject) {
        String query = "SELECT COUNT(*) FROM Grade WHERE student_id = ? AND subject = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, studentId);
            pstmt.setString(2, subject);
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
     * Obtenir le nombre total de notes
     */
    public int getTotalGradeCount() {
        String query = "SELECT COUNT(*) FROM Grade";
        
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
