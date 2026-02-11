package com.my.masterservlet;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

import com.my.master.model.LockerModel;
import com.my.master.services.AddService;
import com.my.master.services.AddServiceImpl;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/add/save")
public class AddSaveController extends HttpServlet {

    private AddService addService;

    @Override
    public void init() {
        addService = new AddServiceImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        LockerModel model = new LockerModel();

        model.setShopNo(request.getParameter("shopNo"));
        model.setLockerNo(request.getParameter("lockerNo"));
        model.setName(request.getParameter("name"));

        String amountStr = request.getParameter("amount");
        if (amountStr == null || amountStr.trim().isEmpty()) {
            throw new IllegalArgumentException("Amount is required");
        }
        model.setAmount(Double.parseDouble(amountStr));

        String dateStr = request.getParameter("txnDate");
        if (dateStr == null || dateStr.trim().isEmpty()) {
            throw new IllegalArgumentException("Date is required");
        }

        DateTimeFormatter formatter =
                DateTimeFormatter.ofPattern("dd-MM-yyyy");
        LocalDate localDate = LocalDate.parse(dateStr, formatter);
        model.setTxnDate(java.sql.Date.valueOf(localDate));

        model.setCreatedBy(
            (String) request.getSession().getAttribute("username")
        );
        model.setIsActive(1);

        addService.saveLocker(model);

        response.sendRedirect(
            request.getContextPath() + "/addlist"
        );
    }

}
