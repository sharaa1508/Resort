package com.oceanview.service;

import com.oceanview.dao.UserDAO;
import com.oceanview.dao.UserDAOImpl;
import com.oceanview.model.AppUser;
import com.oceanview.util.PasswordUtil;

public class AuthService {

    private final UserDAO userDAO = new UserDAOImpl();

    public boolean registerStaff(String fullName, String email, String phone, String password, String role) throws Exception {
        email = email.trim().toLowerCase();
        if (userDAO.findByEmail(email) != null) return false;

        String salt = PasswordUtil.generateSalt();
        String hash = PasswordUtil.hashPassword(password, salt);

        AppUser user = new AppUser();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);
        user.setSalt(salt);
        user.setPasswordHash(hash);
        user.setRole(role);

        return userDAO.createUser(user);
    }

    public AppUser login(String email, String password) throws Exception {
        email = email.trim().toLowerCase();
        AppUser user = userDAO.findByEmail(email);
        if (user == null) return null;

        boolean ok = PasswordUtil.verifyPassword(password, user.getSalt(), user.getPasswordHash());
        return ok ? user : null;
    }
}