package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAO.OrderDAO;
import com.tap.DAO.UserDAO;
import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.Order;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/admin/*")
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User admin = (User) session.getAttribute("user");

        // 🔐 Admin check (email-based)
        if (admin == null || !"admin@gmail.com".equals(admin.getEmail())) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // Get path info
        String path = req.getPathInfo(); // could be null, "/users", "/orders", etc.

        if (path == null || "/".equals(path)) {
            // ✅ Default admin dashboard
            req.getRequestDispatcher("/adminPanel.jsp").forward(req, resp);

        } else if ("/users".equals(path)) {
            // ✅ View all users
            UserDAO userDAO = new UserDAOImpl();
            List<User> users = userDAO.getAllUsers();
            req.setAttribute("users", users);
            req.getRequestDispatcher("/adminUsers.jsp").forward(req, resp);

        } else if ("/orders".equals(path)) {
            // ✅ View all orders
            
            OrderDAO orderDAO = new OrderDAOImpl();
            List<Order> orders = orderDAO.getAllOrders(); // Must fetch all orders
            req.setAttribute("orders", orders);
            req.getRequestDispatcher("/adminOrders.jsp").forward(req, resp);

        } else {
            // ❌ Unknown path, redirect to dashboard
            resp.sendRedirect(req.getContextPath() + "/admin");
        }
    }

    // Optional: You can also implement doPost() later if you want admin actions like deleting users/orders
}
