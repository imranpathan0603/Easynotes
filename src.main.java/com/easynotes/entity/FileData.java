package com.easynotes.entity;
import java.sql.Timestamp;

public class FileData {
    private String department;
    private String topic;
   
    private Timestamp uploadDate;

    public FileData(String department, String topic, Timestamp uploadDate) {
        this.department = department;
        this.topic = topic;
       
        this.uploadDate = uploadDate;
    }

    public String getDepartment() {
        return department;
    }

    public String getTopic() {
        return topic;
    }

    

    public Timestamp getUploadDate() {
        return uploadDate;
    }
}
