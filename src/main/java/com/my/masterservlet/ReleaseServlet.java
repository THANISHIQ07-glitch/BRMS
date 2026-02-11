package com.my.masterservlet;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

import com.my.master.dao.AddDaoImpl;
import com.my.master.model.LockerModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/release")
public class ReleaseServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String fromDate = request.getParameter("fromDate");
        String toDate   = request.getParameter("toDate");
        String id       = request.getParameter("id"); // optional (row-specific)

        LocalDate today = LocalDate.now();

        // ✅ Apply default ONLY on first load
        if (fromDate == null && toDate == null) {
            toDate = today.toString();
            fromDate = today.minusDays(7).toString();
        }

        LocalDate from = LocalDate.parse(fromDate);
        LocalDate to   = LocalDate.parse(toDate);

        if (to.isAfter(today)) to = today;
        if (from.isAfter(to)) from = to;

        AddDaoImpl dao = new AddDaoImpl();

        // 🔥 You can change DAO method if release needs special data
        List<LockerModel> list = dao.getLockerList(from.toString(), to.toString());

        request.setAttribute("lockerList", list);
        request.setAttribute("fromDate", from.toString());
        request.setAttribute("toDate", to.toString());
        request.setAttribute("id", id);

        request.getRequestDispatcher("view/release.jsp")
               .forward(request, response);
    }
}
