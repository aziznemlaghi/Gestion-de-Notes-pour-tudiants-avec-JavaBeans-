<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.StudentWithAverage" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Classement des Étudiants</title>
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
            max-width: 900px;
            margin: 0 auto;
        }
        h2 {
            color: #667eea;
            text-align: center;
            margin-bottom: 10px;
        }
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }
        .actions {
            margin-bottom: 25px;
        }
        .btn {
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            display: inline-block;
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .podium {
            display: flex;
            justify-content: center;
            align-items: flex-end;
            gap: 15px;
            margin: 40px 0;
            min-height: 250px;
        }
        .podium-place {
            text-align: center;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 10px 10px 0 0;
            padding: 20px 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            position: relative;
        }
        .podium-1 { height: 220px; order: 2; min-width: 150px; }
        .podium-2 { height: 180px; order: 1; min-width: 130px; }
        .podium-3 { height: 140px; order: 3; min-width: 130px; }
        .podium-medal {
            font-size: 3em;
            margin-bottom: 10px;
        }
        .podium-name {
            font-size: 1.1em;
            font-weight: bold;
            margin-bottom: 8px;
        }
        .podium-score {
            font-size: 1.5em;
            font-weight: bold;
            background: rgba(255,255,255,0.2);
            padding: 5px 10px;
            border-radius: 8px;
        }
        .ranking-list {
            margin-top: 40px;
        }
        .ranking-item {
            display: flex;
            align-items: center;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 8px;
            margin-bottom: 10px;
            transition: all 0.3s;
        }
        .ranking-item:hover {
            transform: translateX(5px);
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }
        .rank-number {
            font-size: 1.5em;
            font-weight: bold;
            color: #667eea;
            min-width: 50px;
        }
        .student-info {
            flex: 1;
        }
        .student-name {
            font-weight: bold;
            font-size: 1.1em;
        }
        .student-email {
            color: #666;
            font-size: 0.9em;
        }
        .student-average {
            font-size: 1.3em;
            font-weight: bold;
            color: #667eea;
            min-width: 80px;
            text-align: right;
        }
        .mention {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 0.85em;
            font-weight: 600;
            margin-left: 10px;
        }
        .mention-tb { background: #28a745; color: white; }
        .mention-b { background: #17a2b8; color: white; }
        .mention-ab { background: #ffc107; color: #333; }
        .mention-p { background: #fd7e14; color: white; }
        .empty-message {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>🏆 Classement des Étudiants</h2>
        <p class="subtitle">Top 10 des meilleurs moyennes</p>
        
        <div class="actions">
            <a href="index.jsp" class="btn btn-secondary">🏠 Retour à l'accueil</a>
        </div>
        
        <%
            List<StudentWithAverage> topStudents = (List<StudentWithAverage>) request.getAttribute("topStudents");
            
            if (topStudents != null && !topStudents.isEmpty()) {
        %>
        
        <!-- Podium pour le top 3 -->
        <% if (topStudents.size() >= 3) { %>
        <div class="podium">
            <!-- 2ème place -->
            <div class="podium-place podium-2">
                <div class="podium-medal">🥈</div>
                <div class="podium-name"><%= topStudents.get(1).getFullName() %></div>
                <div class="podium-score"><%= String.format("%.2f", topStudents.get(1).getAverage()) %>/20</div>
            </div>
            
            <!-- 1ère place -->
            <div class="podium-place podium-1">
                <div class="podium-medal">🥇</div>
                <div class="podium-name"><%= topStudents.get(0).getFullName() %></div>
                <div class="podium-score"><%= String.format("%.2f", topStudents.get(0).getAverage()) %>/20</div>
            </div>
            
            <!-- 3ème place -->
            <div class="podium-place podium-3">
                <div class="podium-medal">🥉</div>
                <div class="podium-name"><%= topStudents.get(2).getFullName() %></div>
                <div class="podium-score"><%= String.format("%.2f", topStudents.get(2).getAverage()) %>/20</div>
            </div>
        </div>
        <% } %>
        
        <!-- Liste complète -->
        <div class="ranking-list">
            <% 
                for (int i = 0; i < topStudents.size(); i++) {
                    StudentWithAverage student = topStudents.get(i);
                    String mentionClass = "";
                    String mention = student.getMention();
                    
                    if (mention.equals("Très Bien")) mentionClass = "mention-tb";
                    else if (mention.equals("Bien")) mentionClass = "mention-b";
                    else if (mention.equals("Assez Bien")) mentionClass = "mention-ab";
                    else if (mention.equals("Passable")) mentionClass = "mention-p";
            %>
                <div class="ranking-item">
                    <div class="rank-number">#<%= (i + 1) %></div>
                    <div class="student-info">
                        <div class="student-name"><%= student.getFullName() %></div>
                        <div class="student-email"><%= student.getEmail() %></div>
                    </div>
                    <div class="student-average">
                        <%= String.format("%.2f", student.getAverage()) %>/20
                    </div>
                    <span class="mention <%= mentionClass %>"><%= mention %></span>
                </div>
            <% } %>
        </div>
        
        <% } else { %>
            <div class="empty-message">
                <p style="font-size: 1.5em;">📭 Aucun étudiant avec des notes</p>
                <p style="margin-top: 15px; color: #999;">
                    Ajoutez des notes aux étudiants pour voir le classement
                </p>
                <p style="margin-top: 20px;">
                    <a href="addGrade" class="btn btn-secondary">Ajouter des notes</a>
                </p>
            </div>
        <% } %>
    </div>
</body>
</html>
