package com.test.expense_tracker.controller;

import com.test.expense_tracker.dao.ExpenseDAO;
import com.test.expense_tracker.model.Expense;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;

public class AddExpenseServlet extends HttpServlet {
  
    ExpenseDAO expenseDAO = new ExpenseDAO();

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title = req.getParameter("title");
        double amount = Double.parseDouble(req.getParameter("amount"));
        String category = req.getParameter("category");
        Date date = Date.valueOf(req.getParameter("date"));

        Expense expense = new Expense(title, amount, category, date);
        try {
            expenseDAO.addExpense(expense);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        resp.sendRedirect("list");
    }
}
