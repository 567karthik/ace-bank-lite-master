package com.acebank.lite.controllers;

import com.acebank.lite.service.BankService;
import com.acebank.lite.service.BankServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lombok.extern.java.Log;

import java.io.IOException;
import java.io.Serial;

@Log
@WebServlet(name = "ChangePassword", urlPatterns = "/change-password")
public class ChangePassword extends HttpServlet {

    @Serial
    private static final long serialVersionUID = 1L;

    private final BankService bankService = new BankServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("accountNumber") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int accountNumber = (int) session.getAttribute("accountNumber");
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        try {
            // Validate new password matches confirmation
            if (newPassword == null || !newPassword.equals(confirmPassword)) {
                request.setAttribute("errorCode", 400);
                request.setAttribute("errorTitle", "Password Mismatch");
                request.setAttribute("errorMessage", "New password and confirmation do not match. Please try again.");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }

            // Validate minimum length
            if (newPassword.length() < 10) {
                request.setAttribute("errorCode", 400);
                request.setAttribute("errorTitle", "Password Too Short");
                request.setAttribute("errorMessage", "Password must be at least 10 characters long.");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }

            boolean success = bankService.changePassword(accountNumber, currentPassword, newPassword);

            if (success) {
                log.info("Password changed successfully for account: " + accountNumber);
                // Invalidate session and redirect to login
                session.invalidate();
                response.sendRedirect("login.jsp");
            } else {
                log.warning("Password change failed for account: " + accountNumber);
                request.setAttribute("errorCode", 401);
                request.setAttribute("errorTitle", "Incorrect Password");
                request.setAttribute("errorMessage", "Your current password is incorrect. Please try again.");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
            }

        } catch (Exception e) {
            log.severe("ChangePassword Error: " + e.getMessage());
            request.setAttribute("errorCode", 500);
            request.setAttribute("errorTitle", "Password Change Error");
            request.setAttribute("errorMessage", "An unexpected error occurred: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}
