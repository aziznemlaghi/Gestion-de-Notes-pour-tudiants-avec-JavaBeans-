package servlets;

import dao.StudentDAO;
import model.StudentBean;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet pour ajouter un étudiant
 * Respecte le pattern MVC : pas de logique métier ici, juste du traitement de requêtes
 */
@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {
    
    private StudentDAO studentDAO = new StudentDAO();
    
    /**
     * Afficher le formulaire d'ajout
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/addStudent.jsp").forward(request, response);
    }
    
    /**
     * Traiter l'ajout d'un étudiant
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Encodage UTF-8
        request.setCharacterEncoding("UTF-8");
        
        try {
            // Récupérer les paramètres du formulaire
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            
            // Validation côté serveur
            if (firstName == null || firstName.trim().isEmpty() ||
                lastName == null || lastName.trim().isEmpty() ||
                email == null || email.trim().isEmpty()) {
                
                request.setAttribute("error", "Tous les champs sont obligatoires");
                request.getRequestDispatcher("/addStudent.jsp").forward(request, response);
                return;
            }
            
            // Validation email
            if (!email.contains("@") || !email.contains(".")) {
                request.setAttribute("error", "Format d'email invalide");
                request.getRequestDispatcher("/addStudent.jsp").forward(request, response);
                return;
            }
            
            // Vérifier si l'email existe déjà
            if (studentDAO.emailExists(email)) {
                request.setAttribute("error", "Cet email est déjà utilisé");
                request.getRequestDispatcher("/addStudent.jsp").forward(request, response);
                return;
            }
            
            // Créer le JavaBean
            StudentBean student = new StudentBean(firstName.trim(), lastName.trim(), email.trim());
            
            // Ajouter via le DAO
            if (studentDAO.addStudent(student)) {
                // Succès : rediriger vers la liste des étudiants
                response.sendRedirect("listStudents");
            } else {
                request.setAttribute("error", "Erreur lors de l'ajout de l'étudiant");
                request.getRequestDispatcher("/addStudent.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Une erreur s'est produite : " + e.getMessage());
            request.getRequestDispatcher("/addStudent.jsp").forward(request, response);
        }
    }
}
