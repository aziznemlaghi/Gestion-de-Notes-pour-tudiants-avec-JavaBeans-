package model;

import java.io.Serializable;

/**
 * JavaBean représentant une note d'étudiant
 * Respecte les conventions JavaBean
 */
public class GradeBean implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    // Propriétés privées
    private int id;
    private int studentId;
    private String subject;
    private double score;
    
    /**
     * Constructeur sans argument (obligatoire pour JavaBean)
     */
    public GradeBean() {
    }
    
    /**
     * Constructeur avec tous les paramètres
     */
    public GradeBean(int id, int studentId, String subject, double score) {
        this.id = id;
        this.studentId = studentId;
        this.subject = subject;
        this.score = score;
    }
    
    /**
     * Constructeur sans ID (pour insertion)
     */
    public GradeBean(int studentId, String subject, double score) {
        this.studentId = studentId;
        this.subject = subject;
        this.score = score;
    }
    
    // ========== GETTERS ==========
    
    public int getId() {
        return id;
    }
    
    public int getStudentId() {
        return studentId;
    }
    
    public String getSubject() {
        return subject;
    }
    
    public double getScore() {
        return score;
    }
    
    // ========== SETTERS ==========
    
    public void setId(int id) {
        this.id = id;
    }
    
    public void setStudentId(int studentId) {
        this.studentId = studentId;
    }
    
    public void setSubject(String subject) {
        this.subject = subject;
    }
    
    public void setScore(double score) {
        this.score = score;
    }
    
    // ========== MÉTHODES UTILITAIRES ==========
    
    /**
     * Vérifie si la note est valide (entre 0 et 20)
     */
    public boolean isScoreValid() {
        return score >= 0 && score <= 20;
    }
    
    /**
     * Retourne la mention associée à la note
     */
    public String getMention() {
        if (score >= 16) return "Très Bien";
        if (score >= 14) return "Bien";
        if (score >= 12) return "Assez Bien";
        if (score >= 10) return "Passable";
        return "Insuffisant";
    }
    
    /**
     * Vérifie si l'étudiant a réussi (note >= 10)
     */
    public boolean isPassing() {
        return score >= 10;
    }
    
    @Override
    public String toString() {
        return "GradeBean{" +
                "id=" + id +
                ", studentId=" + studentId +
                ", subject='" + subject + '\'' +
                ", score=" + score +
                '}';
    }
    
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        
        GradeBean gradeBean = (GradeBean) o;
        return id == gradeBean.id;
    }
    
    @Override
    public int hashCode() {
        return id;
    }
}
