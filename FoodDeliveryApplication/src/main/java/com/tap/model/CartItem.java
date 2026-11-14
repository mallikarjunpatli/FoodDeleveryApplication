package com.tap.model;

public class CartItem {

    private int menuId;       // ✅ menuId instead of OrderItem
    private String name;
    private int quantity;
    private double price;

    public CartItem(int menuId, String name, int quantity, double price) {
        this.menuId = menuId;
        this.name = name;
        this.quantity = quantity;
        this.price = price;
    }

    public int getMenuId() {
        return menuId;
    }

    public String getName() {
        return name;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public double getTotalPrice() {
        return price * quantity;
    }
}
