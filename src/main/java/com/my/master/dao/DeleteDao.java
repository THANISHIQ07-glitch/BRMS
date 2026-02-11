package com.my.master.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.dbconnection.DBConnection;

public class DeleteDao {

    public void softDelete(int id) {

        String sql = "UPDATE locker_details SET is_active = '0' WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
