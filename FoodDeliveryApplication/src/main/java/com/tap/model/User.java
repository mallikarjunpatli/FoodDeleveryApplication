package com.tap.model;

public class User {

    private int userId;
    private String name;
    private String email;
    private String password;
    private String phone;

    // 🔹 No-argument constructor
    public User() {
    }

    // 🔹 Parameterized constructor
    public User(int userId, String name, String email, String password, String phone) {
        this.userId = userId;
        this.name = name;
        this.email = email;
        this.password = password;
        this.phone = phone;
    }

    // 🔹 Getters & Setters

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    // ⚠️ Used only internally (not returned to JSP)
    public String getPassword() {
        return password;
    }

    // ⚠️ Store encrypted password ideally
    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }
}
