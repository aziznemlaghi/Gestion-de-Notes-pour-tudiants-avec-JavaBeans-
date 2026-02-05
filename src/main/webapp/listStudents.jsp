<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.StudentWithAverage" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Liste des Étudiants</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
            padding: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }
        h2 {
            color: #667eea;
            text-align: center;
            margin-bottom: 30px;
        }
        .actions {
            display: flex;
            justify-content: space-between;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 10px;
        }
        .btn {
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            display: inline-block;
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
        }
        td {
            padding: 12px 15px;
            border-bottom: 1px solid #e0e0e0;
        }
        tr:hover {
            background: #f8f9fa;
        }
        .moyenne {
            font-weight: bold;
            font-size: 1.1em;
        }
        .mention {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 0.85em;
            font-weight: 600;
        }
        .mention-tb { background: #28a745; color: white; }
        .mention-b { background: #17a2b8; color: white; }
        .mention-ab { background: #ffc107; color: #333; }
        .mention-p { background: #fd7e14; color: white; }
        .mention-i { background: #dc3545; color: white; }
        .empty-message {
            text-align: center;
            padding: 40px;
            color: #666;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .stats {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        .stat-card {
            flex: 1;
            min-width: 150px;
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
        }
        .stat-value {
            font-size: 2em;
            font-weight: bold;
            color: #667eea;
        }
        .stat-label {
            color: #666;
            font-size: 0.9em;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>📋 Liste des Étudiants</h2>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="error">
                ❌ <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <div class="actions">
            <a href="index.jsp" class="btn btn-secondary">🏠 Accueil</a>
            <div>
                <a href="addStudent" class="btn btn-primary">➕ Ajouter un Étudiant</a>
                <a href="addGrade" class="btn btn-primary">📝 Ajouter une Note</a>
            </div>
        </div>
        
        <%
            List<StudentWithAverage> students = (List<StudentWithAverage>) request.getAttribute("students");
            
            if (students != null && !students.isEmpty()) {
                // Calculer les statistiques
                int totalStudents = students.size();
                int studentsWithGrades = 0;
                double totalAverage = 0;
                
                for (StudentWithAverage student : students) {
                    if (student.getAverage() > 0) {
                        studentsWithGrades++;
                        totalAverage += student.getAverage();
                    }
                }
                
                double globalAverage = studentsWithGrades > 0 ? totalAverage / studentsWithGrades : 0;
        %>
        
        <div class="stats">
            <div class="stat-card">
                <div class="stat-value"><%= totalStudents %></div>
                <div class="stat-label">Étudiants</div>
            </div>
            <div class="stat-card">
                <div class="stat-value"><%= studentsWithGrades %></div>
                <div class="stat-label">Avec notes</div>
            </div>
            <div class="stat-card">
                <div class="stat-value"><%= String.format("%.2f", globalAverage) %></div>
                <div class="stat-label">Moyenne générale</div>
            </div>
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Nom Complet</th>
                    <th>Email</th>
                    <th>Moyenne</th>
                    <th>Mention</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    int index = 1;
                    for (StudentWithAverage student : students) {
                        String mentionClass = "";
                        String mention = student.getMention();
                        
                        if (mention.equals("Très Bien")) mentionClass = "mention-tb";
                        else if (mention.equals("Bien")) mentionClass = "mention-b";
                        else if (mention.equals("Assez Bien")) mentionClass = "mention-ab";
                        else if (mention.equals("Passable")) mentionClass = "mention-p";
                        else mentionClass = "mention-i";
                %>
                    <tr>
                        <td><%= index++ %></td>
                        <td><strong><%= student.getFullName() %></strong></td>
                        <td><%= student.getEmail() %></td>
                        <td class="moyenne">
                            <%= student.getAverage() > 0 ? String.format("%.2f", student.getAverage()) : "N/A" %>
                        </td>
                        <td>
                            <% if (student.getAverage() > 0) { %>
                                <span class="mention <%= mentionClass %>"><%= mention %></span>
                            <% } else { %>
                                <span style="color: #999;">Pas de notes</span>
                            <% } %>
                        </td>
                        <td>
                            <a href="studentDetails?id=<%= student.getId() %>" 
                               class="btn btn-primary" 
                               style="font-size: 0.85em; padding: 6px 12px;">
                                👁️ Détails
                            </a>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
        
        <% } else { %>
            <div class="empty-message">
                <p style="font-size: 1.5em;">📭 Aucun étudiant enregistré</p>
                <p style="margin-top: 15px;">
                    <a href="addStudent" class="btn btn-primary">Ajouter le premier étudiant</a>
                </p>
            </div>
        <% } %>
    </div>
</body>
</html>
