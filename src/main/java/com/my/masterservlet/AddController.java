package com.my.masterservlet;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

import com.my.master.model.BankModel;
import com.my.master.model.LockerModel;
import com.my.master.services.AddService;
import com.my.master.services.AddServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/add")
public class AddController extends HttpServlet {

    private AddService addService;

    @Override
    public void init() {
        addService = new AddServiceImpl();   
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // fetch bank list from service
        List<BankModel> bankList = addService.getActiveBanks(); // ✅ CORRECT

        request.setAttribute("bankList", bankList);

        request.getRequestDispatcher("view/add.jsp")
               .forward(request, response);
    }


    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        LockerModel model = new LockerModel();
        
        String bankid=request.getParameter("bankId");
        System.out.println(bankid+"----");
        model.setBankId(Long.parseLong(request.getParameter("bankId")));
        model.setShopNo(request.getParameter("shopNo"));
        model.setLockerNo(request.getParameter("lockerNo"));
        model.setName(request.getParameter("name"));
        model.setAmount(Double.parseDouble(request.getParameter("amount")));

        DateTimeFormatter formatter =
                DateTimeFormatter.ofPattern("dd-MM-yyyy");
        LocalDate localDate =
                LocalDate.parse(request.getParameter("txnDate"), formatter);
        model.setTxnDate(java.sql.Date.valueOf(localDate));

        model.setCreatedBy(
            (String) request.getSession().getAttribute("username")
        );

        addService.saveLocker(model);

        response.sendRedirect(
            request.getContextPath() + "/addlist"
        );
    }
}


