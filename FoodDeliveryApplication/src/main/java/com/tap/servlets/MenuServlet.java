package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            String restIdStr = req.getParameter("restaurantId");

            if (restIdStr == null || restIdStr.isEmpty()) {
                System.out.println("restaurantId is missing");
                return;
            }

            int restaurantId = Integer.parseInt(restIdStr);

            MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
            List<Menu> allMenusByRestaurant = menuDAOImpl.getAllMenusByRestaurant(restaurantId);

            req.setAttribute("allMenusByRestaurant", allMenusByRestaurant);

            RequestDispatcher rd = req.getRequestDispatcher("Menu.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
