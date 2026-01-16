package com.FlavourLab.model;

import java.sql.Timestamp;

public class Restaurant {
    private int restaurantId;
    private String name;
    private String description;
    private String address;
    private String phone;
    private String imageUrl;
    private int estimatedDeliveryTime; // in minutes
    private boolean isActive;
    private Timestamp createdAt;
    
    // Constructors
    public Restaurant() {}
    
    public Restaurant(String name, String description, String address, String phone, 
                     String imageUrl, int estimatedDeliveryTime) {
        this.name = name;
        this.description = description;
        this.address = address;
        this.phone = phone;
        this.imageUrl = imageUrl;
        this.estimatedDeliveryTime = estimatedDeliveryTime;
        this.isActive = true;
    }
    
    // Getters and Setters
    public int getRestaurantId() { return restaurantId; }
    public void setRestaurantId(int restaurantId) { this.restaurantId = restaurantId; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    
    public int getEstimatedDeliveryTime() { return estimatedDeliveryTime; }
    public void setEstimatedDeliveryTime(int estimatedDeliveryTime) { 
        this.estimatedDeliveryTime = estimatedDeliveryTime; 
    }
    
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    
    @Override
    public String toString() {
        return "Restaurant [restaurantId=" + restaurantId + ", name=" + name + 
               ",description="+ description +", estimatedDeliveryTime=" + estimatedDeliveryTime + " mins]";
    }
}