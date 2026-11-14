package com.tap.servlets;

import java.io.IOException;

import com.tap.DAO.OrderDAO;
import com.tap.DAO.OrderItemDAO;
import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.OrderItemDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.User;
import com.tap.service.SmsService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Cart cart = (Cart) session.getAttribute("cart");
        User user = (User) session.getAttribute("user");
        Integer restaurantIdObj = (Integer) session.getAttribute("oldRestaurantId");

        // 🔐 Safety checks
        if (user == null || cart == null || cart.getItems().isEmpty() || restaurantIdObj == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int restaurantId = restaurantIdObj;

        // 🧾 Create Order
        Order order = new Order();
        order.setUserId(user.getUserId());
        order.setRestaurantId(restaurantId);
        order.setTotalAmount(cart.getTotalPrice());
        order.setStatus("PLACED");
        order.setPaymentMethod("COD");

        // 🗄 Insert Order
        OrderDAO orderDAO = new OrderDAOImpl();
        int orderId = orderDAO.addOrder(order); // ✅ CORRECT ORDER ID

        // 🗄 Insert Order Items
        OrderItemDAO itemDAO = new OrderItemDAOImpl();

        for (CartItem ci : cart.getItems()) {

            OrderItem oi = new OrderItem();
            oi.setOrderId(orderId); // ✅ USE GENERATED ID
            oi.setMenuId(ci.getMenuId());
            oi.setPrice(ci.getPrice());
            oi.setQuantity(ci.getQuantity());

            itemDAO.addOrderItem(oi);
        }

        // 📱 SMS Notification (✅ CORRECT PLACE)
        String message = "Your order " + orderId + " has been placed successfully";
        SmsService.send(user.getPhone(), message);

        // 🧹 Clear Cart
        cart.clear();
        session.removeAttribute("cart");

        // ✅ Redirect AFTER all processing
        resp.sendRedirect("orderSuccess.jsp");
    }
}
