package com.my.master.services;

import java.util.List;

import com.my.master.model.BankModel;
import com.my.master.model.LockerModel;

public interface AddService {
    void saveLocker(LockerModel model);
    List<BankModel> getActiveBanks();

}


