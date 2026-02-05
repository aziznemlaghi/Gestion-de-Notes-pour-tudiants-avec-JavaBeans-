package servlets;

import dao.StudentDAO;
import model.StudentWithAverage;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * Servlet pour afficher la liste des étudiants avec leurs moyennes
 */
@WebServlet("/listStudents")
public class ListStudentsServlet extends HttpServlet {
    
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // Récupérer tous les étudiants avec leurs moyennes via le DAO
            List<StudentWithAverage> students = studentDAO.getAllStudentsWithAverage();
            
            // Passer la liste au JSP via un attribut
            request.setAttribute("students", students);
            
            // Afficher la page JSP
            request.getRequestDispatcher("/listStudents.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors de la récupération des étudiants");
            request.getRequestDispatcher("/listStudents.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
