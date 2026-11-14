package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
 
import com.tap.DAOImpl.RestaurantsDAOImpl;
import com.tap.model.Restaurant;

@WebServlet("/rest")
public class RestaurantsServlets extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
 
        RestaurantsDAOImpl dao = new RestaurantsDAOImpl();
        List<Restaurant> restaurants = dao.getAllRestaurants();

        for (Restaurant r : restaurants) {
            System.out.println(r);
        }
       

       

        request.setAttribute("restaurants", restaurants);

        RequestDispatcher rd = request.getRequestDispatcher("Restaurants.jsp");
        rd.forward(request, response);
    }
}
