package com.acebank.lite.controllers;

import com.acebank.lite.models.Loan;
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
import java.math.BigDecimal;
import java.util.List;

@Log
@WebServlet(name = "LoanApplication", urlPatterns = "/apply-loan")
public class LoanApplication extends HttpServlet {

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
        String loanType = request.getParameter("loanType");
        String amountStr = request.getParameter("loanAmount");
        String tenureStr = request.getParameter("loanTenure");

        try {
            BigDecimal amount = new BigDecimal(amountStr);
            int tenureMonths = Integer.parseInt(tenureStr);

            // Validation
            if (amount.compareTo(new BigDecimal("10000")) < 0) {
                request.setAttribute("errorCode", 400);
                request.setAttribute("errorTitle", "Invalid Amount");
                request.setAttribute("errorMessage", "Minimum loan amount is ₹10,000.");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }

            if (tenureMonths < 6 || tenureMonths > 360) {
                request.setAttribute("errorCode", 400);
                request.setAttribute("errorTitle", "Invalid Tenure");
                request.setAttribute("errorMessage", "Loan tenure must be between 6 and 360 months.");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }

            boolean success = bankService.applyForLoan(accountNumber, loanType, amount, tenureMonths);

            if (success) {
                log.info("Loan application successful for account: " + accountNumber);
                // Refresh loans in session
                List<Loan> loans = bankService.getLoansByAccount(accountNumber);
                session.setAttribute("loansList", loans);
                response.sendRedirect(request.getContextPath() + "/home");
            } else {
                request.setAttribute("errorCode", 500);
                request.setAttribute("errorTitle", "Loan Application Failed");
                request.setAttribute("errorMessage", "We couldn't process your loan application. Please try again.");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("errorCode", 400);
            request.setAttribute("errorTitle", "Invalid Input");
            request.setAttribute("errorMessage", "Please enter valid numbers for amount and tenure.");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        } catch (Exception e) {
            log.severe("Loan Application Error: " + e.getMessage());
            request.setAttribute("errorCode", 500);
            request.setAttribute("errorTitle", "Application Error");
            request.setAttribute("errorMessage", "An unexpected error occurred: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}
