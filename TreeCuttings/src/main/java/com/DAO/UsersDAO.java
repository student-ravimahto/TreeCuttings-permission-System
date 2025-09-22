package com.DAO;

import com.entity.Users;
import java.util.List;

public interface UsersDAO {
    List<Users> getAll();
    boolean updateStatus(int id, String status);
    boolean deleteUser(int id);
}
