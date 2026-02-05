package servlets;

import dao.GradeDAO;
import dao.StudentDAO;
import model.GradeBean;
import model.StudentBean;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * Servlet pour afficher les détails d'un étudiant et ses notes
 */
@WebServlet("/studentDetails")
public class StudentDetailsServlet extends HttpServlet {
    
    private StudentDAO studentDAO = new StudentDAO();
    private GradeDAO gradeDAO = new GradeDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            String idStr = request.getParameter("id");
            
            if (idStr == null || idStr.trim().isEmpty()) {
                response.sendRedirect("listStudents");
                return;
            }
            
            int studentId = Integer.parseInt(idStr);
            
            // Récupérer l'étudiant
            StudentBean student = studentDAO.getStudentById(studentId);
            
            if (student == null) {
                request.setAttribute("error", "Étudiant non trouvé");
                response.sendRedirect("listStudents");
                return;
            }
            
            // Récupérer ses notes
            List<GradeBean> grades = gradeDAO.getGradesByStudentId(studentId);
            
            // Calculer sa moyenne
            double average = studentDAO.getStudentAverage(studentId);
            
            // Passer les données au JSP
            request.setAttribute("student", student);
            request.setAttribute("grades", grades);
            request.setAttribute("average", average);
            
            request.getRequestDispatcher("/studentDetails.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect("listStudents");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("listStudents");
        }
    }
}
