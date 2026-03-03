package com.oceanview.dao;

import com.oceanview.model.AppUser;

public interface UserDAO {
    AppUser findByEmail(String email) throws Exception;
    boolean createUser(AppUser user) throws Exception;
}