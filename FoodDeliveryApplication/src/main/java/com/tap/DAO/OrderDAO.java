package com.tap.DAO;

import java.util.List;

import com.tap.model.Order;

public interface OrderDAO {

    int addOrder(Order order);

    // 🔹 View orders by user
    List<Order> getOrdersByUserId(int userId);
    
        List<Order> getAllOrders();
    }

