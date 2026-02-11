package com.my.master.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.dbconnection.DBConnection;
import com.my.master.model.BankModel;
import com.my.master.model.LockerModel;

public class AddDaoImpl implements AddDao {

    @Override
    public void insertLocker(LockerModel model) {

        String sql =
            "INSERT INTO locker_details\r\n"
            + "(bank_id, shop_no, locker_no, name, amount, txn_date,\r\n"
            + " created_by, created_date, is_active)\r\n"
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)\r\n"
            + "";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

        	System.out.println("BANK_ID = " + model.getBankId());
        	ps.setLong(1, model.getBankId());
        	
        	ps.setString(2, model.getShopNo());
        	ps.setString(3, model.getLockerNo());
        	ps.setString(4, model.getName());
        	ps.setDouble(5, model.getAmount());
        	ps.setDate(6, new java.sql.Date(model.getTxnDate().getTime()));
        	ps.setString(7, model.getCreatedBy());
        	ps.setTimestamp(8,
        	    new java.sql.Timestamp(model.getCreatedDate().getTime())
        	);
        	ps.setInt(9, model.getIsActive());

        	ps.executeUpdate();


        } catch (Exception e) {
        	e.printStackTrace();
            throw new RuntimeException("DB insert failed", e);
        }
    }
    @Override
    public boolean shopNoExists(String shopNo) {
        String sql = "SELECT 1 FROM locker_details WHERE is_active='1' AND shop_no = ? LIMIT 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, shopNo);
            return ps.executeQuery().next();

        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public boolean lockerNoExists(String lockerNo) {
        String sql = "SELECT 1 FROM locker_details WHERE is_active='1' AND locker_no = ? LIMIT 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, lockerNo);
            return ps.executeQuery().next();

        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
    public List<LockerModel> getLockerList(String fromDate, String toDate) {

        List<LockerModel> list = new ArrayList<>();

        String sql ="SELECT l.id, l.shop_no, l.locker_no, l.name, b.bank_name, l.amount, l.txn_date FROM locker_details l\r\n"
        		+ "JOIN bank_details b ON b.id = l.bank_id\r\n"
        		+ "WHERE l.is_active = 1 AND l.txn_date >= ? AND l.txn_date < DATE_ADD(?, INTERVAL 1 DAY)\r\n"
        		+ "ORDER BY l.txn_date DESC;";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql))
             {
        	ps.setDate(1, java.sql.Date.valueOf(fromDate));
            ps.setDate(2, java.sql.Date.valueOf(toDate));
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {

                LockerModel locker = new LockerModel();
                locker.setId(rs.getInt("id"));
                locker.setShopNo(rs.getString("shop_no"));
                locker.setLockerNo(rs.getString("locker_no"));
                locker.setName(rs.getString("name"));
                locker.setAmount(rs.getDouble("amount"));
                locker.setTxnDate(rs.getDate("txn_date"));
                locker.setBankname(rs.getString("bank_name"));

                list.add(locker);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public List<BankModel> getActiveBanks() {

        List<BankModel> list = new ArrayList<>();

        String sql = "SELECT id, bank_name FROM bank_details";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                BankModel bank = new BankModel();
                bank.setId(rs.getLong("id"));
                bank.setBankName(rs.getString("bank_name"));
                list.add(bank);
            }

        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return list;
    }

}


