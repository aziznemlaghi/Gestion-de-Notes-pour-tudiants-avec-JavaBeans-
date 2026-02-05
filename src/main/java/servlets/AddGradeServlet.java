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
 * Servlet pour ajouter une note à un étudiant
 */
@WebServlet("/addGrade")
public class AddGradeServlet extends HttpServlet {
    
    private GradeDAO gradeDAO = new GradeDAO();
    private StudentDAO studentDAO = new StudentDAO();
    
    /**
     * Afficher le formulaire d'ajout de note
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Récupérer la liste des étudiants pour le select
        List<StudentBean> students = studentDAO.getAllStudents();
        request.setAttribute("students", students);
        
        request.getRequestDispatcher("/addGrade.jsp").forward(request, response);
    }
    
    /**
     * Traiter l'ajout d'une note
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            // Récupérer les paramètres
            String studentIdStr = request.getParameter("studentId");
            String subject = request.getParameter("subject");
            String scoreStr = request.getParameter("score");
            
            // Validation
            if (studentIdStr == null || studentIdStr.trim().isEmpty() ||
                subject == null || subject.trim().isEmpty() ||
                scoreStr == null || scoreStr.trim().isEmpty()) {
                
                request.setAttribute("error", "Tous les champs sont obligatoires");
                doGet(request, response);
                return;
            }
            
            int studentId = Integer.parseInt(studentIdStr);
            double score = Double.parseDouble(scoreStr);
            
            // Validation de la note (entre 0 et 20)
            if (score < 0 || score > 20) {
                request.setAttribute("error", "La note doit être entre 0 et 20");
                doGet(request, response);
                return;
            }
            
            // Vérifier si l'étudiant existe
            StudentBean student = studentDAO.getStudentById(studentId);
            if (student == null) {
                request.setAttribute("error", "Étudiant non trouvé");
                doGet(request, response);
                return;
            }
            
            // Vérifier si une note existe déjà pour cette matière
            if (gradeDAO.gradeExistsForSubject(studentId, subject.trim())) {
                request.setAttribute("error", "Cet étudiant a déjà une note pour cette matière");
                doGet(request, response);
                return;
            }
            
            // Créer le JavaBean
            GradeBean grade = new GradeBean(studentId, subject.trim(), score);
            
            // Ajouter via le DAO
            if (gradeDAO.addGrade(grade)) {
                // Succès
                response.sendRedirect("listStudents");
            } else {
                request.setAttribute("error", "Erreur lors de l'ajout de la note");
                doGet(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Format de nombre invalide");
            doGet(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Une erreur s'est produite : " + e.getMessage());
            doGet(request, response);
        }
    }
}
