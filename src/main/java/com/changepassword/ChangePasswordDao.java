package com.changepassword;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.mindrot.jbcrypt.BCrypt;

import com.dbconnection.DBConnection;

public class ChangePasswordDao {
	public static boolean validateOldPassword(String username, String oldPass) {

	    String sql = "SELECT password FROM login WHERE username=?";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, username);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            String hashedPassword = rs.getString("password");

	            // 🔐 BCrypt-only comparison
	            return BCrypt.checkpw(oldPass, hashedPassword);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return false;
	}
	
	
	public static boolean updatePassword(String username, String hashedPassword) {

	    String sql = "UPDATE login SET password=? WHERE username=?";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, hashedPassword);
	        ps.setString(2, username);

	        return ps.executeUpdate() == 1;

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return false;
	}

}
