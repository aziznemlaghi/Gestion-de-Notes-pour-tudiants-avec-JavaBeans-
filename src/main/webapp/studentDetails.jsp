<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.StudentBean" %>
<%@ page import="model.GradeBean" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Détails Étudiant</title>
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
            max-width: 800px;
            margin: 0 auto;
        }
        h2 {
            color: #667eea;
            margin-bottom: 10px;
        }
        .student-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
        }
        .student-name {
            font-size: 1.8em;
            font-weight: bold;
            margin-bottom: 8px;
        }
        .student-email {
            opacity: 0.9;
        }
        .average-display {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 30px;
        }
        .average-label {
            color: #666;
            font-size: 0.9em;
            margin-bottom: 8px;
        }
        .average-value {
            font-size: 3em;
            font-weight: bold;
            color: #667eea;
        }
        .mention {
            display: inline-block;
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 600;
            margin-top: 10px;
        }
        .mention-tb { background: #28a745; color: white; }
        .mention-b { background: #17a2b8; color: white; }
        .mention-ab { background: #ffc107; color: #333; }
        .mention-p { background: #fd7e14; color: white; }
        .mention-i { background: #dc3545; color: white; }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        thead {
            background: #f8f9fa;
        }
        th {
            padding: 12px;
            text-align: left;
            font-weight: 600;
            color: #333;
            border-bottom: 2px solid #dee2e6;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #e0e0e0;
        }
        .btn {
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            display: inline-block;
            margin-top: 20px;
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .empty-grades {
            text-align: center;
            padding: 40px;
            color: #999;
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            StudentBean student = (StudentBean) request.getAttribute("student");
            List<GradeBean> grades = (List<GradeBean>) request.getAttribute("grades");
            Double average = (Double) request.getAttribute("average");
            
            if (student != null) {
        %>
        
        <div class="student-header">
            <div class="student-name">👤 <%= student.getFullName() %></div>
            <div class="student-email">📧 <%= student.getEmail() %></div>
        </div>
        
        <% if (average != null && average > 0) { 
            String mention = "";
            String mentionClass = "";
            if (average >= 16) {
                mention = "Très Bien";
                mentionClass = "mention-tb";
            } else if (average >= 14) {
                mention = "Bien";
                mentionClass = "mention-b";
            } else if (average >= 12) {
                mention = "Assez Bien";
                mentionClass = "mention-ab";
            } else if (average >= 10) {
                mention = "Passable";
                mentionClass = "mention-p";
            } else {
                mention = "Insuffisant";
                mentionClass = "mention-i";
            }
        %>
        <div class="average-display">
            <div class="average-label">Moyenne Générale</div>
            <div class="average-value"><%= String.format("%.2f", average) %>/20</div>
            <span class="mention <%= mentionClass %>"><%= mention %></span>
        </div>
        <% } %>
        
        <h2>📝 Notes par Matière</h2>
        
        <% if (grades != null && !grades.isEmpty()) { %>
        <table>
            <thead>
                <tr>
                    <th>Matière</th>
                    <th>Note</th>
                    <th>Statut</th>
                </tr>
            </thead>
            <tbody>
                <% for (GradeBean grade : grades) { %>
                <tr>
                    <td><strong><%= grade.getSubject() %></strong></td>
                    <td style="font-size: 1.2em; font-weight: bold; color: <%= grade.isPassing() ? "#28a745" : "#dc3545" %>;">
                        <%= String.format("%.2f", grade.getScore()) %>/20
                    </td>
                    <td>
                        <%= grade.isPassing() ? "✅ Réussi" : "❌ Échoué" %>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
        <div class="empty-grades">
            <p>📭 Aucune note enregistrée pour cet étudiant</p>
            <a href="addGrade" class="btn btn-secondary">Ajouter une note</a>
        </div>
        <% } %>
        
        <% } else { %>
        <p style="text-align: center; color: #999;">Étudiant non trouvé</p>
        <% } %>
        
        <a href="listStudents" class="btn btn-secondary">← Retour à la liste</a>
    </div>
</body>
</html>
