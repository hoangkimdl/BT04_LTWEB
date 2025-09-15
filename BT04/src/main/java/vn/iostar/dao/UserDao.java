package vn.iostar.dao;

import vn.iostar.model.User;

public interface UserDao {
    User login(String username, String password);
    void update(User user);
    User findById(int id);
}
