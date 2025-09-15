package vn.iostar.services;

import vn.iostar.model.User;

public interface UserService 
{
    User login(String username, String password);
    void update(User user);
    User getUserById(int id);
}
