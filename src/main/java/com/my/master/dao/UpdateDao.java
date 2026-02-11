package com.my.master.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.dbconnection.DBConnection;
import com.my.master.model.LockerModel;

public class UpdateDao {

    // 🔹 FETCH BY ID (CORRECT)
    public LockerModel getLockerById(int id) {

        LockerModel l = null;

        String sql = "SELECT id, shop_no, locker_no, name, amount, txn_date, bank_id " +
                "FROM locker_details WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                l = new LockerModel();
                l.setId(rs.getInt("id"));               // 🔑 IMPORTANT
                l.setShopNo(rs.getString("shop_no"));
                l.setLockerNo(rs.getString("locker_no"));
                l.setName(rs.getString("name"));
                l.setAmount(rs.getDouble("amount"));
                l.setTxnDate(rs.getDate("txn_date"));
                l.setBankId(rs.getLong("bank_id"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return l;
    }

    // 🔹 UPDATE BY ID (CORRECT)
    public void updateLocker(LockerModel l) {

        String sql = "UPDATE locker_details SET " +
                     "shop_no = ?, locker_no = ?, name = ?, amount = ?, txn_date = ?, bank_id= ?, modified_by = ?, modified_date = NOW() " +
                     "WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

        	ps.setString(1, l.getShopNo());
        	ps.setString(2, l.getLockerNo());
        	ps.setString(3, l.getName());
        	ps.setDouble(4, l.getAmount());
        	ps.setDate(5, new java.sql.Date(l.getTxnDate().getTime()));

        	ps.setLong(6, l.getBankId());
        	ps.setString(7, l.getCreatedBy());
        	ps.setInt(8, l.getId()); 

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public boolean isShopNoExists(String shopNo, int id) {

        String sql = "SELECT COUNT(*) FROM locker_details " +
                     "WHERE is_active='1' AND shop_no = ? AND id <> ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, shopNo);
            ps.setInt(2, id);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean isLockerNoExists(String lockerNo, int id) {

        String sql = "SELECT COUNT(*) FROM locker_details " +
                     "WHERE is_active='1' AND locker_no = ? AND id <> ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, lockerNo);
            ps.setInt(2, id);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }



}
