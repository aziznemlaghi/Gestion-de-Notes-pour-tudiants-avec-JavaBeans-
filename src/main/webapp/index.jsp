<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion de Notes - Accueil</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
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
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 50px;
            max-width: 800px;
            width: 100%;
        }
        
        h1 {
            color: #667eea;
            text-align: center;
            margin-bottom: 10px;
            font-size: 2.5em;
        }
        
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 40px;
            font-size: 1.1em;
        }
        
        .menu {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }
        
        .menu-item {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        .menu-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
        }
        
        .menu-icon {
            font-size: 3em;
            margin-bottom: 15px;
            display: block;
        }
        
        .menu-title {
            font-size: 1.3em;
            font-weight: bold;
            margin-bottom: 8px;
        }
        
        .menu-description {
            font-size: 0.9em;
            opacity: 0.9;
        }
        
        .features {
            margin-top: 40px;
            padding-top: 30px;
            border-top: 2px solid #f0f0f0;
        }
        
        .features h2 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .features ul {
            list-style: none;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }
        
        .features li {
            padding: 10px 15px;
            background: #f8f9fa;
            border-radius: 8px;
            color: #333;
        }
        
        .features li:before {
            content: "✓ ";
            color: #667eea;
            font-weight: bold;
            margin-right: 8px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📚 Gestion de Notes</h1>
        <p class="subtitle">Système de gestion des notes pour étudiants</p>
        
        <div class="menu">
            <a href="addStudent" class="menu-item">
                <span class="menu-icon">➕</span>
                <div class="menu-title">Ajouter un Étudiant</div>
                <div class="menu-description">Inscrire un nouvel étudiant</div>
            </a>
            
            <a href="addGrade" class="menu-item">
                <span class="menu-icon">📝</span>
                <div class="menu-title">Ajouter une Note</div>
                <div class="menu-description">Attribuer une note à un étudiant</div>
            </a>
            
            <a href="listStudents" class="menu-item">
                <span class="menu-icon">📋</span>
                <div class="menu-title">Liste des Étudiants</div>
                <div class="menu-description">Voir tous les étudiants et leurs moyennes</div>
            </a>
            
            <a href="topStudents" class="menu-item">
                <span class="menu-icon">🏆</span>
                <div class="menu-title">Classement</div>
                <div class="menu-description">Top 10 des meilleurs étudiants</div>
            </a>
        </div>
        
        <div class="features">
            <h2>Fonctionnalités</h2>
            <ul>
                <li>Gestion des étudiants (CRUD)</li>
                <li>Gestion des notes par matière</li>
                <li>Calcul automatique des moyennes</li>
                <li>Classement des étudiants</li>
                <li>Validation des données</li>
                <li>Architecture MVC avec JavaBeans</li>
            </ul>
        </div>
    </div>
</body>
</html>
