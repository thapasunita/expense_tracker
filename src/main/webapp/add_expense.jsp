<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Expense</title>
    <style>
        :root {
            --primary: #1D546C;
            --primary-dark: #1A3D64;
            --primary-darker: #0C2B4E;
            --light: #F4F4F4;
            --text-dark: #0C2B4E;
        }

        body {
            font-family: 'Arial', sans-serif;
            background: var(--primary-dark);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .container {
            background: var(--light);
            padding: 35px 30px;
            border-radius: 14px;
            width: 100%;
            max-width: 450px;
            box-shadow: 0px 6px 25px rgba(0, 0, 0, 0.15);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: var(--primary-darker);
            font-size: 26px;
            font-weight: bold;
        }

        label {
            font-size: 16px;
            margin-bottom: 6px;
            display: block;
            color: var(--text-dark);
            font-weight: 600;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 18px;
            border: 2px solid var(--primary);
            border-radius: 6px;
            font-size: 16px;
            background: white;
            color: var(--text-dark);
        }

        input:focus {
            outline: none;
            border-color: var(--primary-dark);
            box-shadow: 0px 0px 6px rgba(29,84,108,0.4);
        }

        .btn-submit {
            width: 100%;
            background: var(--primary);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-submit:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
        }

        .back-link {
            text-align: center;
            display: block;
            margin-top: 18px;
            text-decoration: none;
            color: var(--primary-dark);
            font-weight: 600;
            transition: 0.3s;
        }

        .back-link:hover {
            color: var(--primary-darker);
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>➕ Add Expense</h2>

    <form action="add" method="post">
        <label>Title</label>
        <input type="text" name="title">

        <label>Amount</label>
        <input type="number" name="amount" step="0.01" min="0" required>

        <label>Category</label>
        <input type="text" name="category" required>

        <label>Date</label>
        <input type="date" name="date" required>

        <button type="submit" class="btn-submit">Save Expense</button>
    </form>

    <a href="index.jsp" class="back-link">⬅ Back to Home</a>
</div>
</body>
</html>
