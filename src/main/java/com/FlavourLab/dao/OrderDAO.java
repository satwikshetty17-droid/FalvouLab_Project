package com.FlavourLab.dao;

import com.FlavourLab.model.Order;
import java.util.List;

public interface OrderDAO {
    // Create
    int createOrder(Order order);
    
    // Read
    Order getOrderById(int orderId);
    List<Order> getOrdersByUser(int userId);
    List<Order> getOrdersByRestaurant(int restaurantId);
    List<Order> getOrdersByStatus(String status);
    List<Order> getAllOrders();
    
    // Update
    boolean updateOrderStatus(int orderId, String status);
    boolean updateOrderDeliveryTime(int orderId, int estimatedDeliveryTime);
    boolean completeOrder(int orderId);
    
    // Delete
    boolean cancelOrder(int orderId);
    
    // Reports
    double getTotalSalesByRestaurant(int restaurantId);
    int getOrderCountByUser(int userId);
}