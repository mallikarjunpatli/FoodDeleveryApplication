package com.tap.model;

public class Menu {

	private int menuId;
	private int restId;
	private String itemName;
	private String description;
	private double price;
	private int isAvailable;
	private String imageUrl;
	private String imagePath;

	// constructor, getters, setters ...

	@Override
	public String toString() {
		return "Menu [menuId=" + menuId + ", restId=" + restId + ", itemName=" + itemName + ", description="
				+ description + ", price=" + price + ", isAvailable=" + isAvailable + ", imagePath=" + imagePath + "]";
	}

// Getters and Setters
	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public int getRestId() {
		return restId;
	}

	public void setRestId(int restId) {
		this.restId = restId;
	}

	public String getItemName() {
		return itemName;
	}

	public void setItemName(String itemName) {
		this.itemName = itemName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public int getIsAvailable() {
		return isAvailable;
	}

	public void setIsAvailable(int b) {
		this.isAvailable = b;
	}

	public String getImageUrl() {
		return imageUrl;
	}

	public void setImageUrl(String imageUrl) {
		this.imageUrl = imageUrl;
	}

	public void setIsAvailable(boolean boolean1) {
		// TODO Auto-generated method stub

	}
}
