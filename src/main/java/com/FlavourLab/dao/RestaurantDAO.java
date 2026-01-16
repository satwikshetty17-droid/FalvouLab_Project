package com.FlavourLab.dao;

import com.FlavourLab.model.Restaurant;
import java.util.List;

public interface RestaurantDAO {
    // Create
    boolean addRestaurant(Restaurant restaurant);
    
    // Read
    Restaurant getRestaurantById(int restaurantId);
    List<Restaurant> getAllRestaurants();
    List<Restaurant> getActiveRestaurants();
    List<Restaurant> searchRestaurantsByName(String name);
    List<Restaurant> getRestaurantsByDeliveryTime(int maxDeliveryTime);
    
    // Update
    boolean updateRestaurant(Restaurant restaurant);
    boolean updateRestaurantStatus(int restaurantId, boolean isActive);
    
    // Delete
    boolean deleteRestaurant(int restaurantId);
}