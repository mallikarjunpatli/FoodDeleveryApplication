package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.MenuDAO;
import com.tap.Utility.DBConnection;
import com.tap.model.Menu;

public class MenuDAOImpl implements MenuDAO {

	private static final String GET_MENUS = "SELECT * FROM menu_table WHERE restaurantId = ? ";
	

	@Override
	public List<Menu> getAllMenusByRestaurant(int restaurantId) {

		List<Menu> menuList = new ArrayList<>();

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(GET_MENUS)) {

			ps.setInt(1, restaurantId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Menu menu = new Menu();

				menu.setMenuId(rs.getInt("menuId"));
				menu.setRestId(rs.getInt("restaurantId"));
				menu.setItemName(rs.getString("itemName"));
				menu.setDescription(rs.getString("description"));
				menu.setPrice(rs.getDouble("price"));
				menu.setIsAvailable(rs.getBoolean("isAvailable"));
				menu.setImageUrl(rs.getString("imagePath"));

				menuList.add(menu);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return menuList;
	}


	@Override
	public Menu getMenu(int menuId) {

	    String sql = "SELECT * FROM menu_table WHERE menuID = ?";

	   
		try (Connection con = DBConnection.getConnection();
				PreparedStatement stmt =  con.prepareStatement(sql)) {

	        stmt.setInt(1, menuId);
	        ResultSet rs = stmt.executeQuery();

	        if (rs.next()) {
	            return mapResultSetToMenu(rs);
	        }

	    } catch (SQLException e) {
	        throw new RuntimeException("Error retrieving menu item", e);
	    }

	    return null;
	}


	private Menu mapResultSetToMenu(ResultSet rs) throws SQLException {

	    Menu menu = new Menu();

	    menu.setMenuId(rs.getInt("menuId"));
	    menu.setRestId(rs.getInt("restaurantId"));
	    menu.setItemName(rs.getString("itemName"));
	    menu.setDescription(rs.getString("description"));
	    menu.setPrice(rs.getDouble("price"));
	    menu.setIsAvailable(rs.getBoolean("isAvailable"));
	    menu.setImageUrl(rs.getString("imagePath"));

	    return menu;
	}



	
}
