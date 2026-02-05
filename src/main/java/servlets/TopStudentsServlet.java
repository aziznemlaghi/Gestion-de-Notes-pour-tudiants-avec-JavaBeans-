package servlets;

import dao.StudentDAO;
import model.StudentWithAverage;
import util.DatabaseUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 * Servlet pour afficher le classement des meilleurs étudiants
 * Basé sur la moyenne des notes
 */
@WebServlet("/topStudents")
public class TopStudentsServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // Récupérer le top 10 des étudiants
            List<StudentWithAverage> topStudents = getTopStudents(10);
            
            // Passer la liste au JSP
            request.setAttribute("topStudents", topStudents);
            
            // Afficher la page JSP
            request.getRequestDispatcher("/topStudents.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors de la récupération du classement");
            request.getRequestDispatcher("/topStudents.jsp").forward(request, response);
        }
    }
    
    /**
     * Récupère le top N des étudiants par moyenne
     */
    private List<StudentWithAverage> getTopStudents(int limit) {
        List<StudentWithAverage> topStudents = new ArrayList<>();
        
        String query = 
            "SELECT s.id, s.first_name, s.last_name, s.email, AVG(g.score) AS moyenne " +
            "FROM Student s " +
            "JOIN Grade g ON s.id = g.student_id " +
            "GROUP BY s.id, s.first_name, s.last_name, s.email " +
            "HAVING moyenne > 0 " +
            "ORDER BY moyenne DESC " +
            "LIMIT " + limit;
        
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                StudentWithAverage student = new StudentWithAverage(
                    rs.getInt("id"),
                    rs.getString("first_name"),
                    rs.getString("last_name"),
                    rs.getString("email"),
                    rs.getDouble("moyenne")
                );
                topStudents.add(student);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return topStudents;
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
