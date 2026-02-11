package com.my.master.services;

import java.util.Date;
import java.util.List;

import com.my.master.dao.AddDao;
import com.my.master.dao.AddDaoImpl;
import com.my.master.model.BankModel;
import com.my.master.model.LockerModel;


public class AddServiceImpl implements AddService {

    private AddDao addDao = new AddDaoImpl();
    
    
    @Override
    public void saveLocker(LockerModel model) {

        // business defaults
        model.setCreatedDate(new Date());
        model.setIsActive(1);

        addDao.insertLocker(model);
    }
    @Override
    public List<BankModel> getActiveBanks() {
        return addDao.getActiveBanks();
    }

}


