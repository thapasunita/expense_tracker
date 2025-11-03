<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Expense Tracker</title>

    <style>

        :root {
            --bg-gradient-start: #1D546C;
            --bg-gradient-mid: #1A3D64;
            --bg-gradient-end: #0C2B4E;
            --text-light: #F4F4F4;
            --card-bg: rgba(255, 255, 255, 0.08);
            --card-border: rgba(255, 255, 255, 0.18);
            --btn-bg: #F4F4F4;
            --btn-text: #0C2B4E;
            --btn-hover-bg: #dcdcdc;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: sans-serif;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            background: linear-gradient(135deg, var(--bg-gradient-start), var(--bg-gradient-mid), var(--bg-gradient-end));
            color: var(--text-light);
        }

        .card {
            background: var(--card-bg);
            backdrop-filter: blur(12px);
            border-radius: 25px;
            padding: 50px 35px;
            width: 100%;
            max-width: 420px;
            text-align: center;
            box-shadow: 0 25px 50px rgba(0,0,0,0.45);
            border: 1px solid var(--card-border);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 35px 60px rgba(0,0,0,0.55);
        }

        .card h1 {
            font-size: 38px;
            margin-bottom: 60px;
            color: var(--text-light);
        }

        .btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            width: 100%;
            padding: 16px;
            margin: 12px 0;
            font-size: 18px;
            font-weight: 600;
            border-radius: 18px;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
            color: var(--btn-text);
            background: var(--btn-bg);
            text-decoration: none;
        }

        .btn:hover {
            background: var(--btn-hover-bg);
            transform: translateY(-3px);
        }

        .footer {
            margin-top: 25px;
            font-size: 15px;
            color: var(--text-light);
            opacity: 0.9;
        }

        @media (max-width: 450px) {
            .card { padding: 35px 20px; }
            .card h1 { font-size: 30px; }
            .btn { font-size: 16px; padding: 14px; }
        }
    </style>

</head>
<body>

<div class="card">
    <h1>Expense Tracker</h1>

    <a href="add_expense.jsp" class="btn">
        ➕ Add Expense
    </a>

    <a href="list" class="btn">
        📋 View Expenses
    </a>

    <p class="footer">Track smart, spend wise ✨</p>
</div>

</body>
</html>
