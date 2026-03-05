package com.oceanview.dao;

import com.oceanview.model.AppUser;
import java.util.List;

public interface UserDAO {
    AppUser findByEmail(String email) throws Exception;
    boolean createUser(AppUser user) throws Exception;
    
    // Admin User Management Features
    List<AppUser> getAllUsers() throws Exception;
    boolean updateRole(int userId, String newRole) throws Exception;
    boolean deactivateUser(int userId) throws Exception;
    boolean resetPassword(int userId, String newPasswordHash, String newSalt) throws Exception;
}