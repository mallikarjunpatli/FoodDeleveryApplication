package com.tap.servlets;

import java.io.IOException;
import java.sql.SQLException;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Carts")
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Cart cart = (Cart) session.getAttribute("cart");
        Integer oldRestaurantId = (Integer) session.getAttribute("oldRestaurantId");

        // Create cart ONLY once
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");

        try {

            // RESET CART ONLY WHEN ADDING FROM A DIFFERENT RESTAURANT
            if ("add".equals(action)) {

                int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));

                if (oldRestaurantId == null || oldRestaurantId != restaurantId) {
                    cart = new Cart();
                    session.setAttribute("cart", cart);
                    session.setAttribute("oldRestaurantId", restaurantId);
                }

                addItemToCart(request, cart);
            }

            else if ("update".equals(action)) {
                updateItemOfCart(request, cart);
            }

            else if ("remove".equals(action)) {
                deleteItem(request, cart);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("Cart.jsp");
    }

    private void addItemToCart(HttpServletRequest request, Cart cart)
            throws SQLException {

        int itemId = Integer.parseInt(request.getParameter("itemId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        MenuDAOImpl dao = new MenuDAOImpl();
        Menu menu = dao.getMenu(itemId);

        if (menu == null) return;

        CartItem item = new CartItem(itemId, menu.getItemName(), quantity, menu.getPrice());

        cart.addItem(item);
    }

    private void updateItemOfCart(HttpServletRequest request, Cart cart) {

        int itemId = Integer.parseInt(request.getParameter("itemId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        cart.updateItem(itemId, quantity);
    }

    private void deleteItem(HttpServletRequest request, Cart cart) {

        int itemId = Integer.parseInt(request.getParameter("itemId"));
        cart.removeItem(itemId);
    }
}
