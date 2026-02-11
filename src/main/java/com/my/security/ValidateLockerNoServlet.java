package com.my.security;

import java.io.IOException;

import com.my.master.dao.AddDao;
import com.my.master.dao.AddDaoImpl;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/validate/lockerNo")
public class ValidateLockerNoServlet extends HttpServlet {

    private AddDao addDao = new AddDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        String lockerNo = request.getParameter("lockerNo");
        boolean exists = addDao.lockerNoExists(lockerNo);

        response.setContentType("application/json");
        response.getWriter().write("{\"exists\": " + exists + "}");
    }
}

