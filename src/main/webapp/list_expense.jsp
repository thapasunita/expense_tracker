<%@ page import="java.util.*, com.test.expense_tracker.model.Expense" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Expense List</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        :root {
            --primary: #1D546C;
            --primary-dark: #1A3D64;
            --primary-darker: #0C2B4E;
            --light: #F4F4F4;
            --text-dark: #0C2B4E;
            --delete-red: red;
            --delete-hover: #bd0404;
        }

        body {
            font-family: Arial, sans-serif;
            background: var(--primary-dark);
            padding: 20px;
            margin: 0;
        }

        .container {
            max-width: 850px;
            background: var(--light);
            margin: auto;
            padding: 25px;
            border-radius: 14px;
            box-shadow: 0px 6px 25px rgba(0, 0, 0, 0.15);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: var(--primary-darker);
            font-size: 26px;
            font-weight: bold;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 17px;
        }

        table th {
            background: var(--primary);
            color: white;
            padding: 12px;
            text-transform: uppercase;
        }

        table td {
            background: #ffffff;
            padding: 12px;
            text-align: center;
            color: var(--text-dark);
            border-bottom: 1px solid #ccd8e0;
        }

        tr:hover td {
            background: #e9f1f6;
        }

        .home-link {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 14px;
            text-decoration: none;
            background: var(--primary);
            color: white;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s;
        }

        .home-link:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
        }

        .btn {
            padding: 6px 12px;
            font-size: 14px;
            border-radius: 6px;
            font-weight: bold;
            text-decoration: none;
            color: var(--light);
            transition: 0.25s;
            display: inline-block;
            margin: 3px;
        }

        /* Edit Button */
        .btn-edit {
            background: var(--primary);
        }

        .btn-edit:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
        }

        /* Delete Button */
        .btn-delete {
            background: var(--delete-red);
        }

        .btn-delete:hover {
            background: var(--delete-hover);
            transform: translateY(-2px);
        }


        @media (max-width: 600px) {
            table, tr, th, td {
                display: block;
            }

            tr {
                margin-bottom: 15px;
                border: 1px solid #ccd8e0;
                border-radius: 8px;
                padding: 10px;
            }

            th {
                background: var(--primary);
                border-radius: 6px 6px 0 0;
                text-align: center;
            }

            td {
                text-align: left;
                padding-left: 45%;
                position: relative;
            }

            td:before {
                content: attr(data-label);
                position: absolute;
                left: 10px;
                font-weight: bold;
                color: var(--text-dark);
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h2>📋 Your Expenses</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Amount</th>
            <th>Category</th>
            <th>Date</th>
            <th>Actions</th>
        </tr>

        <%
            List<Expense> list = (List<Expense>) request.getAttribute("expenseList");
            for (Expense e : list) {
        %>
        <tr>
            <td data-label="ID"><%= e.getId() %>
            </td>
            <td data-label="Title"><%= e.getTitle() %>
            </td>
            <td data-label="Amount">&euro;<%= e.getAmount() %>
            </td>
            <td data-label="Category"><%= e.getCategory() %>
            </td>
            <td data-label="Date"><%= e.getDate() %>
            </td>
            <td data-label="Actions">
                <a href="edit?id=<%= e.getId() %>" class="btn btn-edit">✏ Edit</a>
                <a href="delete?id=<%= e.getId() %>" class="btn btn-delete"
                   onclick="return confirm('Are you sure you want to delete this expense?');">
                    🗑 Delete
                </a>
            </td>
        </tr>
        <% } %>
    </table>

    <center>
        <a href="index.jsp" class="home-link">⬅ Back to Home</a>
    </center>
</div>

</body>
</html>
