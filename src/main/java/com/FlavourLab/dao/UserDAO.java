package com.FlavourLab.dao;

import com.FlavourLab.model.User;
import java.util.List;

public interface UserDAO {
    // Create
    boolean addUser(User user);
    
    // Read
    User getUserById(int userId);
    User getUserByUsername(String username);
    User getUserByEmail(String email);
    List<User> getAllUsers();
    List<User> getUsersByType(String userType);
    
    // Update
    boolean updateUser(User user);
    boolean updatePassword(int userId, String newPassword);
    
    // Delete
    boolean deleteUser(int userId);
    
    // Authentication
    User authenticateUser(String username, String password);
}