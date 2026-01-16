package com.FlavourLab.dao;

import com.FlavourLab.model.OrderItem;
import java.util.List;

public interface OrderItemDAO {
    // Create
    boolean addOrderItem(OrderItem orderItem);
    
    // Read
    OrderItem getOrderItemById(int orderItemId);
    List<OrderItem> getOrderItemsByOrder(int orderId);
    List<OrderItem> getOrderItemsWithDetails(int orderId);
    
    // Update
    boolean updateOrderItemQuantity(int orderItemId, int quantity);
    
    // Delete
    boolean deleteOrderItem(int orderItemId);
    boolean deleteAllItemsFromOrder(int orderId);
}