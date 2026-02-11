package com.logindao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.dbconnection.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

public class LoginDao {

    public static boolean validateUser(String username, String plainPassword) {

        String sql = "SELECT password FROM login WHERE username=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String hashedPassword = rs.getString("password");

                // 🔐 BCrypt ONLY comparison
                return BCrypt.checkpw(plainPassword, hashedPassword);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
