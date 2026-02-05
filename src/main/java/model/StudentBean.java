package model;

import java.io.Serializable;

/**
 * JavaBean représentant un étudiant
 * Respecte les conventions JavaBean :
 * - Constructeur sans argument
 * - Propriétés privées
 * - Getters et Setters publics
 * - Implémente Serializable
 */
public class StudentBean implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    // Propriétés privées
    private int id;
    private String firstName;
    private String lastName;
    private String email;
    
    /**
     * Constructeur sans argument (obligatoire pour JavaBean)
     */
    public StudentBean() {
    }
    
    /**
     * Constructeur avec tous les paramètres
     */
    public StudentBean(int id, String firstName, String lastName, String email) {
        this.id = id;
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
    }
    
    /**
     * Constructeur sans ID (pour insertion)
     */
    public StudentBean(String firstName, String lastName, String email) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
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
    
    // ========== MÉTHODES UTILITAIRES ==========
    
    /**
     * Retourne le nom complet de l'étudiant
     */
    public String getFullName() {
        return firstName + " " + lastName;
    }
    
    /**
     * Vérifie si l'email est valide
     */
    public boolean isEmailValid() {
        return email != null && email.contains("@") && email.contains(".");
    }
    
    @Override
    public String toString() {
        return "StudentBean{" +
                "id=" + id +
                ", firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                ", email='" + email + '\'' +
                '}';
    }
    
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        
        StudentBean that = (StudentBean) o;
        return id == that.id;
    }
    
    @Override
    public int hashCode() {
        return id;
    }
}
