package model;

import java.io.Serializable;

/**
 * JavaBean représentant un étudiant avec sa moyenne
 * Utilisé pour l'affichage dans les JSP
 */
public class StudentWithAverage implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    private int id;
    private String firstName;
    private String lastName;
    private String email;
    private double average;
    
    public StudentWithAverage() {
    }
    
    public StudentWithAverage(int id, String firstName, String lastName, String email, double average) {
        this.id = id;
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.average = average;
    }
    
    // ========== GETTERS ==========
    
    public int getId() {
        return id;
    }
    
    public String getFirstName() {
        return firstName;
    }
    
    public String getLastName() {
        return lastName;
    }
    
    public String getEmail() {
        return email;
    }
    
    public double getAverage() {
        return average;
    }
    
    // ========== SETTERS ==========
    
    public void setId(int id) {
        this.id = id;
    }
    
    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }
    
    public void setLastName(String lastName) {
        this.lastName = lastName;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public void setAverage(double average) {
        this.average = average;
    }
    
    // ========== MÉTHODES UTILITAIRES ==========
    
    public String getFullName() {
        return firstName + " " + lastName;
    }
    
    public String getMention() {
        if (average >= 16) return "Très Bien";
        if (average >= 14) return "Bien";
        if (average >= 12) return "Assez Bien";
        if (average >= 10) return "Passable";
        return "Insuffisant";
    }
    
    public boolean isPassing() {
        return average >= 10;
    }
    
    @Override
    public String toString() {
        return "StudentWithAverage{" +
                "id=" + id +
                ", fullName='" + getFullName() + '\'' +
                ", email='" + email + '\'' +
                ", average=" + average +
                '}';
    }
}
