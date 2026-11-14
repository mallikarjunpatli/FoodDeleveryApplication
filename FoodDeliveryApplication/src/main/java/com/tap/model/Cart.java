package com.tap.model;

import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

public class Cart {

    private Map<Integer, CartItem> items = new HashMap<>();

    public void addItem(CartItem item) {
        int menuId = item.getMenuId(); // ✅ FIXED

        if (items.containsKey(menuId)) {
            CartItem existing = items.get(menuId);
            existing.setQuantity(existing.getQuantity() + item.getQuantity());
        } else {
            items.put(menuId, item);
        }
    }

    public void removeItem(int menuId) {
        items.remove(menuId);
    }

    public void updateItem(int menuId, int quantity) {
        if (items.containsKey(menuId)) {
            items.get(menuId).setQuantity(quantity);
        }
    }

    public Collection<CartItem> getItems() {
        return items.values();
    }

    public double getTotalPrice() {
        double total = 0;
        for (CartItem item : items.values()) {
            total += item.getTotalPrice();
        }
        return total;
    }

    public void clear() {
        items.clear();
    }

    public boolean isEmpty() {
        return items.isEmpty();
    }
}
