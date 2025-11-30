package com.easynotes.entity;

public class User {
    private int id;
    private String name;
    private String phoneNumber;
    private String college;
    private String password;

    // Constructor
    public User(int id, String name, String phoneNumber, String college, String password) {
        this.id = id;
        this.name = name;
        this.phoneNumber = phoneNumber;
        this.college = college;
        this.password = password;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }

    public String getCollege() { return college; }
    public void setCollege(String college) { this.college = college; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}
