package com.test.expense_tracker.controller;

import com.test.expense_tracker.dao.ExpenseDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/delete")
public class DeleteExpenseServlet {

    private ExpenseDAO expenseDAO;

    public void init() throws ServletException {
        expenseDAO = new ExpenseDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String parameter = request.getParameter("id");

        if (parameter != null) {
            int id = Integer.parseInt(parameter);
            try {
                expenseDAO.deleteExpense(id);
            } catch (SQLException e) {
                e.printStackTrace();

            }
        }

        response.sendRedirect("listExpense.jsp");
    }
}
