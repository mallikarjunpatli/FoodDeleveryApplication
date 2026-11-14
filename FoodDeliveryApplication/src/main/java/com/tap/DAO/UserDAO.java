package com.tap.DAO;

import java.util.List;

import com.tap.model.User;

public interface UserDAO {

    User getUserByEmailAndPassword(String email, String password);

    boolean addUser(User user); // ✅ matches your implementation
    

        List<User> getAllUsers();

		boolean deleteUserById(int userId);
		

		    // ✅ Add this
		    User getUserById(int userId);


    }


