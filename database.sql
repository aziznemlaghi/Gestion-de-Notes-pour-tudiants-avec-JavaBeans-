-- ============================================
-- Script de création de la base de données
-- Gestion de Notes pour Étudiants
-- ============================================

-- Supprimer la base de données si elle existe
DROP DATABASE IF EXISTS StudentGradeDB;

-- Créer la base de données
CREATE DATABASE StudentGradeDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Utiliser la base de données
USE StudentGradeDB;

-- ============================================
-- Table: Student
-- ============================================
CREATE TABLE Student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_name (last_name, first_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: Grade
-- ============================================
CREATE TABLE Grade (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    score DOUBLE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES Student(id) ON DELETE CASCADE,
    CONSTRAINT chk_score CHECK (score >= 0 AND score <= 20),
    UNIQUE KEY unique_student_subject (student_id, subject),
    INDEX idx_student (student_id),
    INDEX idx_subject (subject)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Insertion de données de test
-- ============================================

-- Insertion d'étudiants
INSERT INTO Student (first_name, last_name, email) VALUES
('Ahmed', 'Ben Ali', 'ahmed.benali@email.com'),
('Fatma', 'Trabelsi', 'fatma.trabelsi@email.com'),
('Mohamed', 'Jlassi', 'mohamed.jlassi@email.com'),
('Leila', 'Gharbi', 'leila.gharbi@email.com'),
('Karim', 'Saidi', 'karim.saidi@email.com'),
('Amira', 'Ben Salem', 'amira.bensalem@email.com'),
('Youssef', 'Hamdi', 'youssef.hamdi@email.com'),
('Sonia', 'Mezghani', 'sonia.mezghani@email.com'),
('Rami', 'Bouaziz', 'rami.bouaziz@email.com'),
('Nadia', 'Khelifi', 'nadia.khelifi@email.com');

-- Insertion de notes
-- Ahmed Ben Ali (Excellent élève)
INSERT INTO Grade (student_id, subject, score) VALUES
(1, 'Mathématiques', 18.5),
(1, 'Physique', 17.0),
(1, 'Informatique', 19.0),
(1, 'Anglais', 16.5),
(1, 'Français', 17.5);

-- Fatma Trabelsi (Très bon élève)
INSERT INTO Grade (student_id, subject, score) VALUES
(2, 'Mathématiques', 16.0),
(2, 'Physique', 15.5),
(2, 'Informatique', 17.0),
(2, 'Anglais', 16.0),
(2, 'Français', 15.5);

-- Mohamed Jlassi (Bon élève)
INSERT INTO Grade (student_id, subject, score) VALUES
(3, 'Mathématiques', 14.5),
(3, 'Physique', 14.0),
(3, 'Informatique', 15.0),
(3, 'Anglais', 13.5),
(3, 'Français', 14.0);

-- Leila Gharbi (Élève moyen+)
INSERT INTO Grade (student_id, subject, score) VALUES
(4, 'Mathématiques', 13.0),
(4, 'Physique', 12.5),
(4, 'Informatique', 14.0),
(4, 'Anglais', 12.0);

-- Karim Saidi (Élève moyen)
INSERT INTO Grade (student_id, subject, score) VALUES
(5, 'Mathématiques', 11.5),
(5, 'Physique', 11.0),
(5, 'Informatique', 12.0);

-- Amira Ben Salem (Quelques notes)
INSERT INTO Grade (student_id, subject, score) VALUES
(6, 'Mathématiques', 10.5),
(6, 'Français', 11.0);

-- Youssef Hamdi (Une seule note)
INSERT INTO Grade (student_id, subject, score) VALUES
(7, 'Informatique', 13.5);

-- Sonia Mezghani, Rami Bouaziz, Nadia Khelifi n'ont pas encore de notes

-- ============================================
-- Vérification des données
-- ============================================

-- Afficher tous les étudiants
SELECT * FROM Student;

-- Afficher toutes les notes
SELECT * FROM Grade;

-- Afficher les étudiants avec leurs moyennes
SELECT 
    s.id,
    s.first_name,
    s.last_name,
    s.email,
    COALESCE(AVG(g.score), 0) AS average,
    COUNT(g.id) AS nb_grades
FROM Student s
LEFT JOIN Grade g ON s.id = g.student_id
GROUP BY s.id, s.first_name, s.last_name, s.email
ORDER BY average DESC;

-- Top 5 des meilleurs étudiants
SELECT 
    s.id,
    CONCAT(s.first_name, ' ', s.last_name) AS full_name,
    AVG(g.score) AS moyenne
FROM Student s
JOIN Grade g ON s.id = g.student_id
GROUP BY s.id, s.first_name, s.last_name
HAVING moyenne > 0
ORDER BY moyenne DESC
LIMIT 5;

-- Statistiques par matière
SELECT 
    subject AS Matière,
    COUNT(*) AS Nb_Notes,
    MIN(score) AS Min,
    MAX(score) AS Max,
    AVG(score) AS Moyenne
FROM Grade
GROUP BY subject
ORDER BY Moyenne DESC;

-- ============================================
-- Vues utiles (optionnel)
-- ============================================

-- Vue des étudiants avec moyennes
CREATE VIEW v_students_with_average AS
SELECT 
    s.id,
    s.first_name,
    s.last_name,
    s.email,
    COALESCE(AVG(g.score), 0) AS average,
    COUNT(g.id) AS grade_count
FROM Student s
LEFT JOIN Grade g ON s.id = g.student_id
GROUP BY s.id, s.first_name, s.last_name, s.email;

-- Utiliser la vue
SELECT * FROM v_students_with_average ORDER BY average DESC;

-- ============================================
-- FIN DU SCRIPT
-- ============================================
