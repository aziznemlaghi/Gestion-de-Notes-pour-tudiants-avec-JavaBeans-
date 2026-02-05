<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.StudentBean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter une Note</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
            padding: 40px;
            max-width: 500px;
            width: 100%;
        }
        h2 {
            color: #667eea;
            text-align: center;
            margin-bottom: 30px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
        }
        select, input[type="text"], input[type="number"] {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
        }
        select:focus, input:focus {
            outline: none;
            border-color: #667eea;
        }
        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        button, .btn {
            flex: 1;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            text-align: center;
        }
        button[type="submit"] {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .info {
            background: #d1ecf1;
            color: #0c5460;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .required {
            color: #dc3545;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>📝 Ajouter une Note</h2>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="error">
                ❌ <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <%
            List<StudentBean> students = (List<StudentBean>) request.getAttribute("students");
            if (students == null || students.isEmpty()) {
        %>
            <div class="info">
                ℹ️ Aucun étudiant dans la base de données.
                <a href="addStudent">Ajouter un étudiant d'abord</a>
            </div>
        <% } else { %>
            <form action="addGrade" method="post">
                <div class="form-group">
                    <label for="studentId">
                        Sélectionner un étudiant <span class="required">*</span>
                    </label>
                    <select id="studentId" name="studentId" required>
                        <option value="">-- Choisir un étudiant --</option>
                        <% for (StudentBean student : students) { %>
                            <option value="<%= student.getId() %>">
                                <%= student.getFullName() %> (<%= student.getEmail() %>)
                            </option>
                        <% } %>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="subject">
                        Matière <span class="required">*</span>
                    </label>
                    <input 
                        type="text" 
                        id="subject" 
                        name="subject" 
                        required
                        placeholder="Ex: Mathématiques, Physique, Informatique..."
                        list="subjects">
                    <datalist id="subjects">
                        <option value="Mathématiques">
                        <option value="Physique">
                        <option value="Chimie">
                        <option value="Informatique">
                        <option value="Français">
                        <option value="Anglais">
                        <option value="Histoire">
                        <option value="Géographie">
                    </datalist>
                </div>
                
                <div class="form-group">
                    <label for="score">
                        Note sur 20 <span class="required">*</span>
                    </label>
                    <input 
                        type="number" 
                        id="score" 
                        name="score" 
                        required
                        min="0" 
                        max="20" 
                        step="0.01"
                        placeholder="Ex: 15.5">
                </div>
                
                <div class="button-group">
                    <button type="submit">Ajouter la Note</button>
                    <a href="index.jsp" class="btn btn-secondary">Annuler</a>
                </div>
            </form>
        <% } %>
    </div>
</body>
</html>
