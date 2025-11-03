package com.test.expense_tracker.dao;

import com.test.expense_tracker.model.Expense;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExpenseDAO {

    public boolean addExpense(Expense expense) throws SQLException {
        Connection connection = ConnectionManager.getConnection();

        String sql = "INSERT INTO expenses (title, amount, category, date) VALUES (?, ?, ?, ?)";
        PreparedStatement preparedStatement = connection.prepareStatement(sql);

        preparedStatement.setString(1, expense.getTitle());
        preparedStatement.setDouble(2, expense.getAmount());
        preparedStatement.setString(3, expense.getCategory());
        preparedStatement.setDate(4, expense.getDate());

        int effectedRow = preparedStatement.executeUpdate();

        if (effectedRow == 1) {
            System.out.println("Expense added");
            return true;
        } else {
            System.out.println("Something wrong");
            return false;
        }
    }

    public List<Expense> getAllExpense() throws SQLException {

        List<Expense> expenseList = new ArrayList<>();

        Connection connection = ConnectionManager.getConnection();
        Statement statement = connection.createStatement();

        String sql = "SELECT * from expenses";
        ResultSet resultSet = statement.executeQuery(sql);

        while (resultSet.next()) {
            int id = resultSet.getInt("id");
            String title = resultSet.getString("title");
            double amount = resultSet.getDouble("amount");
            String category = resultSet.getString("category");
            Date date = resultSet.getDate("date");

            Expense expense = new Expense(id, title, amount, category, date);
            expenseList.add(expense);
        }
        return expenseList;

    }

    public boolean updateExpense(Expense expense) throws SQLException {
        Connection connection = ConnectionManager.getConnection();
        Statement statement = connection.createStatement();

        String sql = "update expenses set title = '" + expense.getTitle() + "', amount = '" + expense.getAmount() + "', category = '" + expense.getCategory() + "', date = '" + expense.getDate() + "' where id = " + expense.getId() + ";";
        int rowUpdate = statement.executeUpdate(sql);

        if (rowUpdate == 1) {
            System.out.println("Successfully updated");
            return true;
        }
        return false;
    }

    public boolean deleteExpense(int id) throws SQLException {
        Connection connection = ConnectionManager.getConnection();
        Statement statement = connection.createStatement();

        String sql = "delete from expenses where id = " + id + ";";
        int deletedRow = statement.executeUpdate(sql);

        if (deletedRow == 1) {
            System.out.println("Successfully deleted");
            return true;
        }

        return false;

    }


}
