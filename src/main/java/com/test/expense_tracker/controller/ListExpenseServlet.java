package com.test.expense_tracker.controller;

import com.test.expense_tracker.dao.ExpenseDAO;
import com.test.expense_tracker.model.Expense;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class ListExpenseServlet extends HttpServlet {
    private ExpenseDAO dao = new ExpenseDAO();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException, ServletException {
        try {
            req.setAttribute("expenseList", dao.getAllExpense());
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        RequestDispatcher rd = req.getRequestDispatcher("list_expense.jsp");
        rd.forward(req, resp);
    }

    protected void doDelete(HttpServletRequest request, HttpServletResponse response) {

    }
}
