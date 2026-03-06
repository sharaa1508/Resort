package com.oceanview.dao;

import com.oceanview.model.AppUser;
import com.oceanview.util.DBUtil;
import java.util.ArrayList;
import java.util.List;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAOImpl implements UserDAO {

    @Override
    public AppUser findByEmail(String email) throws Exception {
        String sql = "SELECT * FROM users WHERE email = ?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;

                AppUser u = new AppUser();
                u.setUserId(rs.getInt("user_id"));
                u.setFullName(rs.getString("full_name"));
                u.setEmail(rs.getString("email"));
                u.setPhone(rs.getString("phone"));
                u.setPasswordHash(rs.getString("password_hash"));
                u.setSalt(rs.getString("salt"));
                u.setRole(rs.getString("role"));
                return u;
            }
        }
    }

    @Override
    public boolean createUser(AppUser user) throws Exception {
        String sql = "INSERT INTO users(full_name,email,phone,password_hash,salt,role) VALUES(?,?,?,?,?,?)";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, user.getFullName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getPasswordHash());
            ps.setString(5, user.getSalt());
            ps.setString(6, user.getRole());
            return ps.executeUpdate() == 1;
        }
    }

    @Override
    public List<AppUser> getAllUsers() throws Exception {
        List<AppUser> users = new ArrayList<>();
        String sql = "SELECT * FROM users";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
             
             while(rs.next()) {
                 AppUser u = new AppUser();
                 u.setUserId(rs.getInt("user_id"));
                 u.setFullName(rs.getString("full_name"));
                 u.setEmail(rs.getString("email"));
                 u.setPhone(rs.getString("phone"));
                 u.setRole(rs.getString("role"));
                 users.add(u);
             }
        }
        return users;
    }

    @Override
    public boolean updateRole(int userId, String newRole) throws Exception {
        String sql = "UPDATE users SET role = ? WHERE user_id = ?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
             ps.setString(1, newRole);
             ps.setInt(2, userId);
             return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean deactivateUser(int userId) throws Exception {
        // Assuming deactivation means setting role to 'DEACTIVATED' or removing login access.
        // We will update role to 'DEACTIVATED' since there's no status field in the original model.
        String sql = "UPDATE users SET role = 'DEACTIVATED' WHERE user_id = ?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
             ps.setInt(1, userId);
             return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean resetPassword(int userId, String newPasswordHash, String newSalt) throws Exception {
        String sql = "UPDATE users SET password_hash = ?, salt = ? WHERE user_id = ?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
             ps.setString(1, newPasswordHash);
             ps.setString(2, newSalt);
             ps.setInt(3, userId);
             return ps.executeUpdate() > 0;
        }
    }
}