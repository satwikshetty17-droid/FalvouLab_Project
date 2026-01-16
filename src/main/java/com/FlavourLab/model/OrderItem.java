package com.FlavourLab.model;

public class OrderItem {
    private int orderItemId;
    private int orderId;
    private int itemId;
    private int quantity;
    private double price;
    private double subtotal;
    private MenuItem menuItem; // For joining with menu_items
    
    // Constructors
    public OrderItem() {}
    
    public OrderItem(int orderId, int itemId, int quantity, double price) {
        this.orderId = orderId;
        this.itemId = itemId;
        this.quantity = quantity;
        this.price = price;
        this.subtotal = price * quantity;
    }
    
    // Getters and Setters
    public int getOrderItemId() { return orderItemId; }
    public void setOrderItemId(int orderItemId) { this.orderItemId = orderItemId; }
    
    public int getOrderId() { return orderId; }
    public void setOrderId(int orderId) { this.orderId = orderId; }
    
    public int getItemId() { return itemId; }
    public void setItemId(int itemId) { this.itemId = itemId; }
    
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { 
        this.quantity = quantity;
        this.subtotal = this.price * quantity;
    }
    
    public double getPrice() { return price; }
    public void setPrice(double price) { 
        this.price = price;
        this.subtotal = price * this.quantity;
    }
    
    public double getSubtotal() { return subtotal; }
    public void setSubtotal(double subtotal) { this.subtotal = subtotal; }
    
    public MenuItem getMenuItem() { return menuItem; }
    public void setMenuItem(MenuItem menuItem) { this.menuItem = menuItem; }
    
    @Override
    public String toString() {
        return "OrderItem [itemId=" + itemId + ", quantity=" + quantity + 
               ", price=$" + price + ", subtotal=$" + subtotal + "]";
    }
}