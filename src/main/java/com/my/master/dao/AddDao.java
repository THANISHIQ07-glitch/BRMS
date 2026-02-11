package com.my.master.dao;

import java.util.List;

import com.my.master.model.BankModel;
import com.my.master.model.LockerModel;

public interface AddDao {
    void insertLocker(LockerModel model);
    boolean shopNoExists(String shopNo);
    boolean lockerNoExists(String lockerNo);
    List<BankModel> getActiveBanks();

}


