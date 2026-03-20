package com.ec.entity;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "admin")
public class Election_comission {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY) // ✅ AUTO_INCREMENT
    private int admin_id;

    @Column(nullable = false)
    private String username;

    @Column(nullable = false, unique = true)
    private String email;

    @Column(nullable = false)
    private String password;

    private String role;

    @Column(name = "created_at")
    private LocalDateTime created_at;

    // ✅ Auto set timestamp
    @PrePersist
    protected void onCreate() {
        this.created_at = LocalDateTime.now();
    }

    // Getters & Setters

    public int getAdmin_id() {
        return admin_id;
    }

    public void setAdmin_id(int admin_id) {
        this.admin_id = admin_id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public LocalDateTime getCreated_at() {
        return created_at;
    }

    public void setCreated_at(LocalDateTime created_at) {
        this.created_at = created_at;
    }

    // Constructors

    public Election_comission() {}

    public Election_comission(int admin_id, String username, String email, String password, String role,
                              LocalDateTime created_at) {
        this.admin_id = admin_id;
        this.username = username;
        this.email = email;
        this.password = password;
        this.role = role;
        this.created_at = created_at;
    }
}