<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Added cache control tags -->
    <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate">
    <meta http-equiv="Pragma" content="no-cache">
    <meta http-equiv="Expires" content="0">
    <title>CollabSpace - Signup</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* Your original CSS - completely unchanged */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #1a1a1a, #2d2d2d);
            color: #e5e5e5;
            line-height: 1.6;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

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

        .signup-container {
            background: linear-gradient(145deg, #262626, #1e1e1e);
            border-radius: 10px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
            padding: 40px;
            max-width: 400px;
            width: 100%;
            margin: 100px auto 20px;
            text-align: center;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .signup-container h2 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            background: linear-gradient(to right, #60a5fa, #f472b6);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            font-weight: 600;
        }

        .signup-container form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .signup-container input {
            padding: 10px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 5px;
            font-size: 1rem;
            background: rgba(255, 255, 255, 0.05);
            color: #e5e5e5;
            outline: none;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }

        .signup-container input:focus {
            border-color: #60a5fa;
            box-shadow: 0 0 8px rgba(96, 165, 250, 0.3);
        }

        .signup-container button {
            background: linear-gradient(135deg, #4b5dfa, #ec4899);
            color: white;
            border: none;
            padding: 12px;
            font-size: 1rem;
            font-weight: 500;
            border-radius: 5px;
            cursor: pointer;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .signup-container button:hover {
            background: linear-gradient(135deg, #3b82f6, #db2777);
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.5);
        }

        .signup-container .error {
            color: #f87171;
            font-size: 0.9rem;
            display: none;
            text-align: center;
        }

        .signup-container .login-link {
            margin-top: 15px;
            font-size: 0.9rem;
        }

        .signup-container .login-link a {
            color: #60a5fa;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .signup-container .login-link a:hover {
            color: #f472b6;
            text-decoration: underline;
        }

        footer {
            text-align: center;
            padding: 20px;
            background: linear-gradient(135deg, #1e1e1e, #3b3b3b);
            color: #e5e5e5;
            font-size: 0.9rem;
            position: fixed;
            bottom: 0;
            width: 100%;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        @media (max-width: 768px) {
            .signup-container {
                padding: 20px;
                margin: 80px 20px 20px;
            }

            header h1 {
                font-size: 1.5rem;
            }

            .signup-container h2 {
                font-size: 1.5rem;
            }

            .signup-container input {
                font-size: 0.95rem;
            }

            .signup-container button {
                font-size: 0.95rem;
            }
        }
    </style>
</head>
<body>
<header>
    <h1>CollabSpace</h1>
</header>

<div class="signup-container">
    <h2>Create Your Account</h2>
    <form id="signupForm" action="signup" method="post">
        <input type="text" id="username" name="username" placeholder="Username" required>
        <input type="email" id="email" name="email" placeholder="Email" required>
        <input type="password" id="password" name="password" placeholder="Password" required>
        <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm Password" required>
        <p id="errorMessage" class="error">Passwords do not match</p>
        <button type="submit">Signup</button>
    </form>
    <div class="login-link">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</div>

<footer>
    &copy; 2025 CollabSpace. All rights reserved.
</footer>

<script>
    // Your original validation script
    document.getElementById('signupForm').addEventListener('submit', function(e) {
        const password = document.getElementById('password').value;
        const confirmPassword = document.getElementById('confirmPassword').value;
        const errorMessage = document.getElementById('errorMessage');

        if (password !== confirmPassword) {
            e.preventDefault();
            errorMessage.style.display = 'block';
        } else {
            errorMessage.style.display = 'none';
        }
    });

    // Only added this back button fix
    window.onpageshow = function(event) {
        if (event.persisted) {
            window.location.reload();
        }
    };
</script>
</body>
</html>
