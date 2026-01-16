package com.FlavourLab.main;

import com.FlavourLab.dao.*;
import com.FlavourLab.dao.impl.*;
import com.FlavourLab.model.*;
import com.FlavourLab.util.DatabaseConnection;
import java.util.List;
import java.util.Scanner;

public class FlavourLabApp {
    private static Scanner scanner = new Scanner(System.in);
    private static UserDAO userDAO = new UserDAOImpl();
    private static RestaurantDAO restaurantDAO = new RestaurantDAOImpl();
    private static MenuItemDAO menuItemDAO = new MenuItemDAOImpl();
    private static OrderDAO orderDAO = new OrderDAOImpl();
    private static OrderItemDAO orderItemDAO = new OrderItemDAOImpl();
    
    public static void main(String[] args) {
        System.out.println("=== Welcome to FlavourLab Food Delivery System ===\n");
        
        while (true) {
            System.out.println("\n===== MAIN MENU =====");
            System.out.println("1. User Management");
            System.out.println("2. Restaurant Management");
            System.out.println("3. Menu Management");
            System.out.println("4. Order Management");
            System.out.println("5. Demo Operations");
            System.out.println("6. Exit");
            System.out.print("Enter your choice: ");
            
            int choice = scanner.nextInt();
            scanner.nextLine(); // Consume newline
            
            switch (choice) {
                case 1:
                    userManagementMenu();
                    break;
                case 2:
                    restaurantManagementMenu();
                    break;
                case 3:
                    menuManagementMenu();
                    break;
                case 4:
                    orderManagementMenu();
                    break;
                case 5:
                    runDemoOperations();
                    break;
               
                default:
                    System.out.println("Invalid choice! Please try again.");
            }
        }
    }
    
    private static void userManagementMenu() {
        while (true) {
            System.out.println("\n===== USER MANAGEMENT =====");
            System.out.println("1. Register New User");
            System.out.println("2. View All Users");
            System.out.println("3. Search User by Username");
            System.out.println("4. Update User");
            System.out.println("5. Delete User");
            System.out.println("6. Authenticate User");
            System.out.println("7. Back to Main Menu");
            System.out.print("Enter your choice: ");
            
            int choice = scanner.nextInt();
            scanner.nextLine();
            
            switch (choice) {
                case 1:
                    registerUser();
                    break;
                case 2:
                    viewAllUsers();
                    break;
                case 3:
                    searchUserByUsername();
                    break;
                case 4:
                    updateUser();
                    break;
                case 5:
                    deleteUser();
                    break;
                case 6:
                    authenticateUser();
                    break;
                case 7:
                    return;
                default:
                    System.out.println("Invalid choice!");
            }
        }
    }
    
    private static void registerUser() {
        System.out.println("\n--- Register New User ---");
        System.out.print("Enter Username: ");
        String username = scanner.nextLine();
        
        System.out.print("Enter Password: ");
        String password = scanner.nextLine();
        
        System.out.print("Enter Email: ");
        String email = scanner.nextLine();
        
        System.out.print("Enter Phone: ");
        String phone = scanner.nextLine();
        
        System.out.print("Enter Address: ");
        String address = scanner.nextLine();
        
        System.out.print("Enter User Type (CUSTOMER/ADMIN/RESTAURANT_OWNER): ");
        String userType = scanner.nextLine();
        
        User user = new User(username, password, email, phone, address, userType);
        boolean success = userDAO.addUser(user);
        
        if (success) {
            System.out.println("User registered successfully!");
        } else {
            System.out.println("Failed to register user.");
        }
    }
    
    private static void viewAllUsers() {
        System.out.println("\n--- All Users ---");
        List<User> users = userDAO.getAllUsers();
        
        if (users.isEmpty()) {
            System.out.println("No users found.");
        } else {
            for (User user : users) {
                System.out.println(user);
            }
        }
    }
    
    private static void searchUserByUsername() {
        System.out.print("\nEnter Username to search: ");
        String username = scanner.nextLine();
        
        User user = userDAO.getUserByUsername(username);
        if (user != null) {
            System.out.println("User Found: " + user);
        } else {
            System.out.println("User not found.");
        }
    }
    
    private static void restaurantManagementMenu() {
        while (true) {
            System.out.println("\n===== RESTAURANT MANAGEMENT =====");
            System.out.println("1. Add New Restaurant");
            System.out.println("2. View All Restaurants");
            System.out.println("3. View Active Restaurants");
            System.out.println("4. Search Restaurant by Name");
            System.out.println("5. Update Restaurant");
            System.out.println("6. Back to Main Menu");
            System.out.print("Enter your choice: ");
            
            int choice = scanner.nextInt();
            scanner.nextLine();
            
            switch (choice) {
                case 1:
                    addRestaurant();
                    break;
                case 2:
                    viewAllRestaurants();
                    break;
                case 3:
                    viewActiveRestaurants();
                    break;
                case 4:
                    searchRestaurantByName();
                    break;
                case 5:
                    updateRestaurant();
                    break;
                case 6:
                    return;
                default:
                    System.out.println("Invalid choice!");
            }
        }
    }
    
    private static void addRestaurant() {
        System.out.println("\n--- Add New Restaurant ---");
        System.out.print("Enter Restaurant Name: ");
        String name = scanner.nextLine();
        
        System.out.print("Enter Description: ");
        String description = scanner.nextLine();
        
        System.out.print("Enter Address: ");
        String address = scanner.nextLine();
        
        System.out.print("Enter Phone: ");
        String phone = scanner.nextLine();
        
        System.out.print("Enter Image URL: ");
        String imageUrl = scanner.nextLine();
        
        System.out.print("Enter Estimated Delivery Time (minutes): ");
        int deliveryTime = scanner.nextInt();
        scanner.nextLine();
        
        Restaurant restaurant = new Restaurant(name, description, address, phone, imageUrl, deliveryTime);
        boolean success = restaurantDAO.addRestaurant(restaurant);
        
        if (success) {
            System.out.println("Restaurant added successfully!");
        } else {
            System.out.println("Failed to add restaurant.");
        }
    }
    
    private static void viewAllRestaurants() {
        System.out.println("\n--- All Restaurants ---");
        List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
        
        if (restaurants.isEmpty()) {
            System.out.println("No restaurants found.");
        } else {
            for (Restaurant restaurant : restaurants) {
                System.out.println(restaurant);
            }
        }
    }
    
    private static void menuManagementMenu() {
        while (true) {
            System.out.println("\n===== MENU MANAGEMENT =====");
            System.out.println("1. Add Menu Item");
            System.out.println("2. View Menu Items by Restaurant");
            System.out.println("3. Update Menu Item");
            System.out.println("4. Back to Main Menu");
            System.out.print("Enter your choice: ");
            
            int choice = scanner.nextInt();
            scanner.nextLine();
            
            switch (choice) {
                case 1:
                    addMenuItem();
                    break;
                case 2:
                    viewMenuItemsByRestaurant();
                    break;
                case 3:
                    updateMenuItem();
                    break;
                case 4:
                    return;
                default:
                    System.out.println("Invalid choice!");
            }
        }
    }
    
    private static void addMenuItem() {
        System.out.println("\n--- Add Menu Item ---");
        System.out.print("Enter Restaurant ID: ");
        int restaurantId = scanner.nextInt();
        scanner.nextLine();
        
        System.out.print("Enter Item Name: ");
        String name = scanner.nextLine();
        
        System.out.print("Enter Description: ");
        String description = scanner.nextLine();
        
        System.out.print("Enter Price: ");
        double price = scanner.nextDouble();
        scanner.nextLine();
        
        System.out.print("Enter Category: ");
        String category = scanner.nextLine();
        
        System.out.print("Enter Image URL: ");
        String imageUrl = scanner.nextLine();
        
        MenuItem menuItem = new MenuItem(restaurantId, name, description, price, category, imageUrl);
        boolean success = menuItemDAO.addMenuItem(menuItem);
        
        if (success) {
            System.out.println("Menu item added successfully!");
        } else {
            System.out.println("Failed to add menu item.");
        }
    }
    
    private static void orderManagementMenu() {
        while (true) {
            System.out.println("\n===== ORDER MANAGEMENT =====");
            System.out.println("1. Create New Order");
            System.out.println("2. View Orders by User");
            System.out.println("3. Update Order Status");
            System.out.println("4. View Order Details");
            System.out.println("5. Back to Main Menu");
            System.out.print("Enter your choice: ");
            
            int choice = scanner.nextInt();
            scanner.nextLine();
            
            switch (choice) {
                case 1:
                    createOrder();
                    break;
                case 2:
                    viewOrdersByUser();
                    break;
                case 3:
                    updateOrderStatus();
                    break;
                case 4:
                    viewOrderDetails();
                    break;
                case 5:
                    return;
                default:
                    System.out.println("Invalid choice!");
            }
        }
    }
    
    private static void createOrder() {
        System.out.println("\n--- Create New Order ---");
        System.out.print("Enter User ID: ");
        int userId = scanner.nextInt();
        
        System.out.print("Enter Restaurant ID: ");
        int restaurantId = scanner.nextInt();
        
        System.out.print("Enter Total Amount: ");
        double totalAmount = scanner.nextDouble();
        scanner.nextLine();
        
        System.out.print("Enter Delivery Address: ");
        String deliveryAddress = scanner.nextLine();
        
        System.out.print("Enter Payment Mode (COD/ONLINE/CARD): ");
        String paymentMode = scanner.nextLine();
        
        System.out.print("Enter Estimated Delivery Time (minutes): ");
        int estimatedTime = scanner.nextInt();
        scanner.nextLine();
        
        Order order = new Order(userId, restaurantId, totalAmount, deliveryAddress, paymentMode);
        order.setEstimatedDeliveryTime(estimatedTime);
        
        int orderId = orderDAO.createOrder(order);
        
        if (orderId > 0) {
            System.out.println("Order created successfully! Order ID: " + orderId);
            
            // Add order items
            System.out.print("How many items in this order? ");
            int itemCount = scanner.nextInt();
            scanner.nextLine();
            
            for (int i = 1; i <= itemCount; i++) {
                System.out.println("\nItem " + i + ":");
                System.out.print("Enter Menu Item ID: ");
                int itemId = scanner.nextInt();
                
                System.out.print("Enter Quantity: ");
                int quantity = scanner.nextInt();
                
                System.out.print("Enter Price per Item: ");
                double price = scanner.nextDouble();
                scanner.nextLine();
                
                OrderItem orderItem = new OrderItem(orderId, itemId, quantity, price);
                orderItemDAO.addOrderItem(orderItem);
            }
            
            System.out.println("Order with items created successfully!");
        } else {
            System.out.println("Failed to create order.");
        }
    }
    
    private static void viewOrdersByUser() {
        System.out.print("\nEnter User ID: ");
        int userId = scanner.nextInt();
        scanner.nextLine();
        
        List<Order> orders = orderDAO.getOrdersByUser(userId);
        
        if (orders.isEmpty()) {
            System.out.println("No orders found for this user.");
        } else {
            System.out.println("\n--- Orders for User ID " + userId + " ---");
            for (Order order : orders) {
                System.out.println(order);
            }
        }
    }
    
    private static void runDemoOperations() {
        System.out.println("\n=== DEMO OPERATIONS ===");
        
        // Demo: View all active restaurants
        System.out.println("\n1. Active Restaurants:");
        List<Restaurant> restaurants = restaurantDAO.getActiveRestaurants();
        for (Restaurant r : restaurants) {
            System.out.println("  - " + r.getName() + " (Delivery: " + r.getEstimatedDeliveryTime() + " mins)");
        }
        
        // Demo: View menu items for first restaurant
        if (!restaurants.isEmpty()) {
            int firstRestaurantId = restaurants.get(0).getRestaurantId();
            System.out.println("\n2. Menu Items for " + restaurants.get(0).getName() + ":");
            List<MenuItem> menuItems = menuItemDAO.getAvailableMenuItemsByRestaurant(firstRestaurantId);
            for (MenuItem item : menuItems) {
                System.out.println("  - " + item.getName() + ": $" + item.getPrice());
            }
        }
        
        // Demo: Count total users
        List<User> users = userDAO.getAllUsers();
        System.out.println("\n3. Total Users in System: " + users.size());
        
        // Demo: Get total sales for first restaurant
        if (!restaurants.isEmpty()) {
            double sales = orderDAO.getTotalSalesByRestaurant(restaurants.get(0).getRestaurantId());
            System.out.println("\n4. Total Sales for " + restaurants.get(0).getName() + ": $" + sales);
        }
    }
    
    private static void updateUser() {
        System.out.print("\nEnter User ID to update: ");
        int userId = scanner.nextInt();
        scanner.nextLine();
        
        User user = userDAO.getUserById(userId);
        if (user == null) {
            System.out.println("User not found!");
            return;
        }
        
        System.out.println("Current Details: " + user);
        System.out.print("Enter new Email: ");
        String email = scanner.nextLine();
        
        System.out.print("Enter new Phone: ");
        String phone = scanner.nextLine();
        
        System.out.print("Enter new Address: ");
        String address = scanner.nextLine();
        
        System.out.print("Enter new User Type: ");
        String userType = scanner.nextLine();
        
        user.setEmail(email);
        user.setPhone(phone);
        user.setAddress(address);
        user.setUserType(userType);
        
        boolean success = userDAO.updateUser(user);
        if (success) {
            System.out.println("User updated successfully!");
        } else {
            System.out.println("Failed to update user.");
        }
    }
    
    private static void deleteUser() {
        System.out.print("\nEnter User ID to delete: ");
        int userId = scanner.nextInt();
        scanner.nextLine();
        
        System.out.print("Are you sure? (yes/no): ");
        String confirmation = scanner.nextLine();
        
        if (confirmation.equalsIgnoreCase("yes")) {
            boolean success = userDAO.deleteUser(userId);
            if (success) {
                System.out.println("User deleted successfully!");
            } else {
                System.out.println("Failed to delete user.");
            }
        } else {
            System.out.println("Deletion cancelled.");
        }
    }
    
    private static void authenticateUser() {
        System.out.print("\nEnter Username: ");
        String username = scanner.nextLine();
        
        System.out.print("Enter Password: ");
        String password = scanner.nextLine();
        
        User user = userDAO.authenticateUser(username, password);
        if (user != null) {
            System.out.println("Authentication successful! Welcome, " + user.getUsername());
            System.out.println("User Type: " + user.getUserType());
        } else {
            System.out.println("Authentication failed! Invalid username or password.");
        }
    }
    
    private static void viewActiveRestaurants() {
        System.out.println("\n--- Active Restaurants ---");
        List<Restaurant> restaurants = restaurantDAO.getActiveRestaurants();
        
        if (restaurants.isEmpty()) {
            System.out.println("No active restaurants found.");
        } else {
            for (Restaurant restaurant : restaurants) {
                System.out.println(restaurant);
            }
        }
    }
    
    private static void searchRestaurantByName() {
        System.out.print("\nEnter Restaurant Name to search: ");
        String name = scanner.nextLine();
        
        List<Restaurant> restaurants = restaurantDAO.searchRestaurantsByName(name);
        if (restaurants.isEmpty()) {
            System.out.println("No restaurants found with that name.");
        } else {
            System.out.println("\n--- Search Results ---");
            for (Restaurant restaurant : restaurants) {
                System.out.println(restaurant);
            }
        }
    }
    
    private static void updateRestaurant() {
        System.out.print("\nEnter Restaurant ID to update: ");
        int restaurantId = scanner.nextInt();
        scanner.nextLine();
        
        Restaurant restaurant = restaurantDAO.getRestaurantById(restaurantId);
        if (restaurant == null) {
            System.out.println("Restaurant not found!");
            return;
        }
        
        System.out.println("Current Details: " + restaurant);
        System.out.print("Enter new Name: ");
        String name = scanner.nextLine();
        
        System.out.print("Enter new Description: ");
        String description = scanner.nextLine();
        
        System.out.print("Enter new Address: ");
        String address = scanner.nextLine();
        
        System.out.print("Enter new Phone: ");
        String phone = scanner.nextLine();
        
        System.out.print("Enter new Image URL: ");
        String imageUrl = scanner.nextLine();
        
        System.out.print("Enter new Estimated Delivery Time: ");
        int deliveryTime = scanner.nextInt();
        scanner.nextLine();
        
        System.out.print("Is Active? (true/false): ");
        boolean isActive = scanner.nextBoolean();
        scanner.nextLine();
        
        restaurant.setName(name);
        restaurant.setDescription(description);
        restaurant.setAddress(address);
        restaurant.setPhone(phone);
        restaurant.setImageUrl(imageUrl);
        restaurant.setEstimatedDeliveryTime(deliveryTime);
        restaurant.setActive(isActive);
        
        boolean success = restaurantDAO.updateRestaurant(restaurant);
        if (success) {
            System.out.println("Restaurant updated successfully!");
        } else {
            System.out.println("Failed to update restaurant.");
        }
    }
    
    private static void viewMenuItemsByRestaurant() {
        System.out.print("\nEnter Restaurant ID: ");
        int restaurantId = scanner.nextInt();
        scanner.nextLine();
        
        List<MenuItem> menuItems = menuItemDAO.getAvailableMenuItemsByRestaurant(restaurantId);
        if (menuItems.isEmpty()) {
            System.out.println("No menu items found for this restaurant.");
        } else {
            System.out.println("\n--- Menu Items ---");
            for (MenuItem item : menuItems) {
                System.out.println(item);
            }
        }
    }
    
    private static void updateMenuItem() {
        System.out.print("\nEnter Menu Item ID to update: ");
        int itemId = scanner.nextInt();
        scanner.nextLine();
        
        MenuItem menuItem = menuItemDAO.getMenuItemById(itemId);
        if (menuItem == null) {
            System.out.println("Menu item not found!");
            return;
        }
        
        System.out.println("Current Details: " + menuItem);
        System.out.print("Enter new Name: ");
        String name = scanner.nextLine();
        
        System.out.print("Enter new Description: ");
        String description = scanner.nextLine();
        
        System.out.print("Enter new Price: ");
        double price = scanner.nextDouble();
        scanner.nextLine();
        
        System.out.print("Enter new Category: ");
        String category = scanner.nextLine();
        
        System.out.print("Enter new Image URL: ");
        String imageUrl = scanner.nextLine();
        
        System.out.print("Is Available? (true/false): ");
        boolean isAvailable = scanner.nextBoolean();
        scanner.nextLine();
        
        menuItem.setName(name);
        menuItem.setDescription(description);
        menuItem.setPrice(price);
        menuItem.setCategory(category);
        menuItem.setImageUrl(imageUrl);
        menuItem.setAvailable(isAvailable);
        
        boolean success = menuItemDAO.updateMenuItem(menuItem);
        if (success) {
            System.out.println("Menu item updated successfully!");
        } else {
            System.out.println("Failed to update menu item.");
        }
    }
    
    private static void updateOrderStatus() {
        System.out.print("\nEnter Order ID: ");
        int orderId = scanner.nextInt();
        scanner.nextLine();
        
        System.out.print("Enter new Status (PENDING/CONFIRMED/PREPARING/ON_THE_WAY/DELIVERED/CANCELLED): ");
        String status = scanner.nextLine();
        
        boolean success = orderDAO.updateOrderStatus(orderId, status);
        if (success) {
            System.out.println("Order status updated successfully!");
        } else {
            System.out.println("Failed to update order status.");
        }
    }
    
    private static void viewOrderDetails() {
        System.out.print("\nEnter Order ID: ");
        int orderId = scanner.nextInt();
        scanner.nextLine();
        
        Order order = orderDAO.getOrderById(orderId);
        if (order == null) {
            System.out.println("Order not found!");
            return;
        }
        
        System.out.println("\n--- Order Details ---");
        System.out.println("Order ID: " + order.getOrderId());
        System.out.println("User ID: " + order.getUserId());
        System.out.println("Restaurant ID: " + order.getRestaurantId());
        System.out.println("Total Amount: $" + order.getTotalAmount());
        System.out.println("Status: " + order.getStatus());
        System.out.println("Payment Mode: " + order.getPaymentMode());
        System.out.println("Estimated Delivery Time: " + order.getEstimatedDeliveryTime() + " minutes");
        System.out.println("Created At: " + order.getCreatedAt());
        
        // Get order items
        List<OrderItem> orderItems = orderItemDAO.getOrderItemsWithDetails(orderId);
        if (!orderItems.isEmpty()) {
            System.out.println("\n--- Order Items ---");
            for (OrderItem item : orderItems) {
                System.out.println("Item: " + item.getMenuItem().getName() + 
                                 ", Quantity: " + item.getQuantity() + 
                                 ", Price: $" + item.getPrice() + 
                                 ", Subtotal: $" + item.getSubtotal());
            }
        }
    }
}