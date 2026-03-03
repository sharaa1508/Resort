package com.oceanview.service;

import com.oceanview.dao.UserDAO;
import com.oceanview.dao.UserDAOImpl;
import com.oceanview.model.AppUser;
import com.oceanview.util.PasswordUtil;

public class AuthService {

    private final UserDAO userDAO = new UserDAOImpl();

    public String signupUser(String fullName, String email, String phone, String password) throws Exception {
        // Only USER can signup
        if (userDAO.findByEmail(email) != null) {
            return "Email already registered. Please login.";
        }

        String salt = PasswordUtil.generateSalt();
        String hash = PasswordUtil.hashPassword(password, salt);

        AppUser user = new AppUser();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);
        user.setSalt(salt);
        user.setPasswordHash(hash);
        user.setRole("USER");

        boolean ok = userDAO.createUser(user);
        return ok ? "Signup successful. Please login." : "Signup failed. Try again.";
    }

    public String addReceptionist(String fullName, String email, String phone, String password) throws Exception {
        if (userDAO.findByEmail(email) != null) {
            return "Email already registered.";
        }

        String salt = PasswordUtil.generateSalt();
        String hash = PasswordUtil.hashPassword(password, salt);

        AppUser user = new AppUser();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);
        user.setSalt(salt);
        user.setPasswordHash(hash);
        user.setRole("RECEPTIONIST");

        boolean ok = userDAO.createUser(user);
        return ok ? "Receptionist added successfully." : "Failed to add receptionist.";
    }


    public AppUser login(String email, String password) throws Exception {
        AppUser user = userDAO.findByEmail(email);
        if (user == null) return null;

        boolean ok = PasswordUtil.verifyPassword(password, user.getSalt(), user.getPasswordHash());
        return ok ? user : null;
    }
}