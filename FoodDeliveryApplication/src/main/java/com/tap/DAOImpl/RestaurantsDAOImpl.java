package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.Utility.DBConnection;
import com.tap.model.Restaurant;

public class RestaurantsDAOImpl implements RestaurantDAO {

	private static final String GET_ALL_RESTAURANTS = "SELECT * FROM restaurant_table";

	@Override
	public List<Restaurant> getAllRestaurants() {

		List<Restaurant> restaurants = new ArrayList<>();
		Connection connection = DBConnection.getConnection();

		if (connection == null) {
			System.out.println("❌ Database connection is NULL");
			return restaurants;
		}

		try (
				PreparedStatement pstmt = connection.prepareStatement(GET_ALL_RESTAURANTS);
				ResultSet res = pstmt.executeQuery()) {

			while (res.next()) {

				int restaurantId = res.getInt("restaurantId");

				String name = res.getString("name");
				if (name == null)
					name = "Unknown";

				String cuisineType = res.getString("cuisineType");
				if (cuisineType == null)
					cuisineType = "Not specified";

				int deliveryTime = res.getInt("deliveryTime");

				String address = res.getString("address");
				if (address == null)
					address = "Not available";

				int adminUserId = res.getInt("adminUserId");

				double rating = res.getDouble("rating");

				boolean isActive = res.getBoolean("isActive");

				String imagePath = res.getString("imagePath");
				if (imagePath == null || imagePath.isEmpty()) {
					imagePath = "default_restaurant.jpg";
				}

				// Create Restaurant object
				Restaurant restaurant = new Restaurant(restaurantId, name, cuisineType, deliveryTime, address,
						adminUserId, rating, isActive, imagePath);

				restaurants.add(restaurant);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return restaurants;
	}

	@Override
	public int addRestaurant(Restaurant restaurant) {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public Restaurant getRestaurant(int restaurantId) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public void updateRestaurant(Restaurant restaurant) {
		// TODO Auto-generated method stub

	}

	@Override
	public void deleteRestaurant(int restaurantId) {
		// TODO Auto-generated method stub

	}

}
