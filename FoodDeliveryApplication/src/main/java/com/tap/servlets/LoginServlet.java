package com.tap.servlets;

import java.io.IOException;

import com.tap.DAO.UserDAO;
import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1️⃣ Read form data
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // 2️⃣ DAO call
        UserDAO userDAO = new UserDAOImpl();
        User user = userDAO.getUserByEmailAndPassword(email, password);

        // 3️⃣ Check user
        if (user != null) {

            // Create session
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // Redirect to restaurant list page
            response.sendRedirect("rest");

        } else {
            // Invalid login
            response.sendRedirect("login.jsp?error=1");
        }
    }
}
