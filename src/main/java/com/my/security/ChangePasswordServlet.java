package com.my.security;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.changepassword.ChangePasswordDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/change-password")
public class ChangePasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Just show the page
        req.getRequestDispatcher("view/changePassword.jsp")
           .forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException { HttpSession session = req.getSession(false);
            String username = (String) session.getAttribute("username");

            String oldPass = req.getParameter("oldPassword");
            String newPass = req.getParameter("newPassword");
            String confirmPass = req.getParameter("confirmPassword");

            // 1. New password match check
            if (!newPass.equals(confirmPass)) {
                req.setAttribute("error", "New passwords do not match");
                req.getRequestDispatcher("view/changePassword.jsp")
                   .forward(req, res);
                return;
            }

            // 2. Old password validation (PLAIN TEXT for now)
            if (!ChangePasswordDao.validateOldPassword(username, oldPass)) {
                req.setAttribute("error", "Old password is incorrect");
                req.getRequestDispatcher("view/changePassword.jsp")
                   .forward(req, res);
                return;
            }

            // 3. Encrypt new password
            String hashedPassword = BCrypt.hashpw(newPass, BCrypt.gensalt(12));

            // 4. Update DB
            boolean updated = ChangePasswordDao.updatePassword(username, hashedPassword);

            if (updated) {
                req.setAttribute("success", "Password changed successfully");
            } else {
                req.setAttribute("error", "Failed to update password");
            }

            req.getRequestDispatcher("view/changePassword.jsp")
               .forward(req, res);


    }
}

