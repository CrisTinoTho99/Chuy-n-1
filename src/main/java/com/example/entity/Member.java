package com.example.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "Member")
public class Member {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    
    @Column(nullable = false, unique = true, length = 50)
    private String username;
    
    @Column(nullable = false, length = 100)
    private String email;
    
    @Column(nullable = false, length = 100)
    private String password;
    
    @Column(length = 50)
    private String firstname;
    
    @Column(length = 50)
    private String lastname;
    
    @Column(length = 20)
    private String phone;
    
    @Column(columnDefinition = "TEXT")
    private String description;
    
    @Column(name = "createdate", nullable = false, updatable = false)
    private LocalDateTime createdate;
    
    @Column(name = "updatetime")
    private LocalDateTime updatetime;
    
    @PrePersist
    protected void onCreate() {
        createdate = LocalDateTime.now();
        updatetime = LocalDateTime.now();
    }
    
    @PreUpdate
    protected void onUpdate() {
        updatetime = LocalDateTime.now();
    }
    
    // Constructors
    public Member() {}
    
    public Member(String username, String email, String password, String firstname, String lastname, String phone) {
        this.username = username;
        this.email = email;
        this.password = password;
        this.firstname = firstname;
        this.lastname = lastname;
        this.phone = phone;
    }
    
    // Getters and Setters
    public Integer getId() {
        return id;
    }
    
    public void setId(Integer id) {
        this.id = id;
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
    
    public String getFirstname() {
        return firstname;
    }
    
    public void setFirstname(String firstname) {
        this.firstname = firstname;
    }
    
    public String getLastname() {
        return lastname;
    }
    
    public void setLastname(String lastname) {
        this.lastname = lastname;
    }
    
    public String getPhone() {
        return phone;
    }
    
    public void setPhone(String phone) {
        this.phone = phone;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public LocalDateTime getCreatedate() {
        return createdate;
    }
    
    public void setCreatedate(LocalDateTime createdate) {
        this.createdate = createdate;
    }
    
    public LocalDateTime getUpdatetime() {
        return updatetime;
    }
    
    public void setUpdatetime(LocalDateTime updatetime) {
        this.updatetime = updatetime;
    }
}
