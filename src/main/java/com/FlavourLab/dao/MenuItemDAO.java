package com.FlavourLab.dao;

import com.FlavourLab.model.MenuItem;
import java.util.List;

public interface MenuItemDAO {
    // Create
    boolean addMenuItem(MenuItem menuItem);
    
    // Read
    MenuItem getMenuItemById(int itemId);
    List<MenuItem> getMenuItemsByRestaurant(int restaurantId);
    List<MenuItem> getAvailableMenuItemsByRestaurant(int restaurantId);
    List<MenuItem> getMenuItemsByCategory(int restaurantId, String category);
    
    // Update
    boolean updateMenuItem(MenuItem menuItem);
    boolean updateMenuItemAvailability(int itemId, boolean isAvailable);
    boolean updateMenuItemPrice(int itemId, double newPrice);
    
    // Delete
    boolean deleteMenuItem(int itemId);
}