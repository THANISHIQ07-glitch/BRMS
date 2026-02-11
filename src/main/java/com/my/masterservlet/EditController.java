package com.my.masterservlet;

import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

import com.my.master.dao.UpdateDao;
import com.my.master.model.BankModel;
import com.my.master.model.LockerModel;
import com.my.master.services.AddService;
import com.my.master.services.AddServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/edit")
public class EditController extends HttpServlet {

    private UpdateDao dao = new UpdateDao();
    private AddService addService;

    @Override
    public void init() {
        addService = new AddServiceImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/addlist");
            return;
        }

        int id = Integer.parseInt(idStr);
        LockerModel locker = dao.getLockerById(id);

        if (locker == null) {
            response.sendRedirect(request.getContextPath() + "/addlist");
            return;
        }

        List<BankModel> bankList = addService.getActiveBanks();

        request.setAttribute("locker", locker);
        request.setAttribute("bankList", bankList);

        request.getRequestDispatcher("view/edit.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String shopNo = request.getParameter("shopNo");
        String lockerNo = request.getParameter("lockerNo");

        boolean shopExists = dao.isShopNoExists(shopNo, id);
        boolean lockerExists = dao.isLockerNoExists(lockerNo, id);

        if (shopExists || lockerExists) {

            String errorMsg;
            if (shopExists && lockerExists) {
                errorMsg = "Shop No and Locker No already exist.";
            } else if (shopExists) {
                errorMsg = "Shop No already exists.";
            } else {
                errorMsg = "Locker No already exists.";
            }

            LockerModel locker = dao.getLockerById(id);
            List<BankModel> bankList = addService.getActiveBanks();

            request.setAttribute("locker", locker);
            request.setAttribute("bankList", bankList);
            request.setAttribute("error", errorMsg);

            request.getRequestDispatcher("view/edit.jsp")
                   .forward(request, response);
            return;
        }

        LockerModel locker = new LockerModel();
        locker.setId(id);
        locker.setShopNo(shopNo);
        locker.setLockerNo(lockerNo);
        locker.setName(request.getParameter("name"));
        locker.setAmount(Double.parseDouble(request.getParameter("amount")));

        LocalDate localDate =
            LocalDate.parse(request.getParameter("txnDate"));
        locker.setTxnDate(Date.valueOf(localDate));

        locker.setBankId(Long.parseLong(request.getParameter("bankId")));
        locker.setCreatedBy(
            (String) request.getSession().getAttribute("username")
        );

        dao.updateLocker(locker);

        response.sendRedirect(request.getContextPath() + "/addlist");
    }
}

