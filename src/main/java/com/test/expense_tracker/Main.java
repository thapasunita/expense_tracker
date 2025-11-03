package com.test.expense_tracker;

import com.test.expense_tracker.dao.ExpenseDAO;
import com.test.expense_tracker.model.Expense;

import java.sql.Date;
import java.sql.SQLException;

public class Main {

    public static void main(String[] args) throws SQLException {
        ExpenseDAO expenseDAO = new ExpenseDAO();

        Date date = Date.valueOf("2025-4-27");


        Expense expense1 = new Expense(8,"Auchan", 35.0, "Groceries", date);
        Expense expense2 = new Expense(9,"Auchan", 45.0, "Groceries", date);
//        expenseDAO.addExpense(expense);

//        System.out.println(expenseDAO.getAllExpense());
//        expenseDAO.updateExpense(expense);
        expenseDAO.deleteExpense(7);


    }
}
