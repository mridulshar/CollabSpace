<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CollabHub - Login</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #1a1a1a, #2d2d2d);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            color: #e5e5e5;
        }

        /* Header */
        header {
            background: linear-gradient(135deg, #2d2d2d, #3b3b3b);
            color: #e5e5e5;
            padding: 20px;
            text-align: center;
            position: fixed;
            top: 0;
            width: 100%;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
            z-index: 100;
        }

        header h1 {
            font-size: 2rem;
            font-weight: 600;
            background: linear-gradient(to right, #60a5fa, #f472b6);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .login-container {
            background: linear-gradient(145deg, #262626, #1e1e1e);
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
            width: 320px;
            max-width: 90%;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            position: relative;
            margin-top: 80px; /* Adjusted for fixed header */
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            font-size: 1.8rem;
            font-weight: 600;
            background: linear-gradient(to right, #60a5fa, #f472b6);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        label {
            font-weight: 500;
            display: block;
            margin: 10px 0 5px;
            color: #a1a1aa;
            font-size: 0.9rem;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            background: rgba(255, 255, 255, 0.05);
            color: #e5e5e5;
            font-size: 14px;
            box-sizing: border-box;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            outline: none;
            border-color: #60a5fa;
            box-shadow: 0 0 8px rgba(96, 165, 250, 0.3);
        }

        button {
            width: 100%;
            padding: 10px;
            background: linear-gradient(135deg, #4b5dfa, #ec4899);
            color: white;
            font-size: 16px;
            font-weight: 500;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 15px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.5);
            background: linear-gradient(135deg, #3b82f6, #db2777);
        }

        .error {
            color: #f87171;
            font-size: 14px;
            text-align: center;
            margin-top: 10px;
        }

        .signup-link {
            margin-top: 15px;
            font-size: 0.9rem;
            text-align: center;
        }

        .signup-link a {
            color: #60a5fa;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .signup-link a:hover {
            color: #f472b6;
            text-decoration: underline;
        }

        .remember-me {
            display: flex;
            align-items: center;
            margin-top: 10px;
            font-size: 0.9rem;
        }

        .remember-me input {
            width: auto;
            margin-right: 8px;
        }

        @media (max-width: 480px) {
            .login-container {
                padding: 20px 25px;
                width: 90%;
            }

            h2 {
                font-size: 1.5rem;
            }

            input[type="text"], input[type="password"] {
                font-size: 13px;
            }

            button {
                font-size: 14px;
            }

            header h1 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
<header>
    <h1>CollabSpace</h1>
</header>

<div class="login-container">
    <h2>Login</h2>
    <form action="login" method="post">
        <label for="username">Username</label>
        <input type="text" id="username" name="username" placeholder="Username" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" required>

        <div class="remember-me">
            <input type="checkbox" id="rememberMe" name="rememberMe">
            <label for="rememberMe">Remember me</label>
        </div>

        <button type="submit">Login</button>
    </form>

    <%
        String errorMsg = (String) request.getAttribute("error");
        if (errorMsg != null) {
    %>
    <p class="error"><%= errorMsg %></p>
    <%
        }
    %>

    <div class="signup-link">
        Don't have an account? <a href="signup.jsp">Signup</a>
    </div>
</div>
</body>
</html>
