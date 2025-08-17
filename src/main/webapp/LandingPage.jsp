<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CollabSpace - Welcome</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #0a0a0a 0%, #121212 50%, #1a1a1a 100%);
            color: #ffffff;
            overflow-x: hidden;
            min-height: 100vh;
        }

        /* Subtle geometric patterns */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image:
                    radial-gradient(circle at 25% 25%, rgba(50, 50, 50, 0.1) 0%, transparent 50%),
                    radial-gradient(circle at 75% 75%, rgba(30, 30, 30, 0.1) 0%, transparent 50%);
            pointer-events: none;
            z-index: -1;
        }

        /* Header */
        header {
            background: rgba(10, 10, 10, 0.95);
            backdrop-filter: blur(20px);
            padding: 2rem 3rem;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.4);
            border-bottom: 1px solid rgba(100, 100, 100, 0.15);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h1 {
            font-size: 1.75rem;
            font-weight: 800;
            background: linear-gradient(135deg, #818cf8, #a78bfa);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            letter-spacing: -0.025em;
        }

        .header-buttons {
            display: flex;
            gap: 0.75rem;
        }

        .header-buttons button {
            padding: 0.5rem 1.5rem;
            border: none;
            border-radius: 10px;
            font-size: 0.875rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .login-btn {
            background: transparent;
            color: #ffffff;
            border: 1px solid #3f3f46;
        }
        .login-btn:hover {
            background: #18181b;
            color: #f4f4f5;
            border-color: #52525b;
        }

        .signup-btn {
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: white;
        }
        .signup-btn:hover {
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.4);
        }

        /* Hero Section */
        .hero {
            max-width: 1300px;
            margin: 4rem auto;
            padding: 4rem 2rem;
            text-align: center;
            background: rgba(40, 40, 40, 0.9);
            backdrop-filter: blur(20px);
            border-radius: 16px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.05);
        }

        .hero h2 {
            font-size: 2.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, #818cf8, #a78bfa);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin-bottom: 1.5rem;
            letter-spacing: -0.025em;
            line-height: 1.1;
        }

        .hero p {
            font-size: 1.25rem;
            color: #e2e8f0;
            max-width: 600px;
            margin: 0 auto 2.5rem;
            line-height: 1.6;
            font-weight: 400;
        }

        .cta-button {
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: white;
            padding: 1rem 2.5rem;
            border: none;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 4px 14px rgba(99, 102, 241, 0.4);
            text-transform: uppercase;
            letter-spacing: 0.025em;
        }
        .cta-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(99, 102, 241, 0.6);
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
        }

        /* Features Section */
        .features {
            max-width: 1300px;
            margin: 4rem auto;
            padding: 0 2rem;
            display: grid;
            grid-template-columns: repeat(3, minmax(250px, 1fr));
            gap: 2.5rem;
        }

        .feature-card {
            background: rgba(30, 30, 30, 0.9);
            backdrop-filter: blur(10px);
            border-radius: 12px;
            padding: 1.5rem;
            min-height: 200px;
            text-align: left;
            border: 1px solid rgba(100, 100, 100, 0.1);
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.4);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(90deg, var(--card-color), transparent);
        }

        .feature-card:nth-child(1) {
            --card-color: #6366f1;
        }
        .feature-card:nth-child(2) {
            --card-color: #8b5cf6;
        }
        .feature-card:nth-child(3) {
            --card-color: #06b6d4;
        }

        .feature-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.5);
        }

        .feature-card h3 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #ffffff;
            margin-bottom: 1rem;
            position: relative;
            padding-left: 1.5rem;
            background: linear-gradient(135deg, #818cf8, #a78bfa);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .feature-card h3::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 8px;
            height: 8px;
            background: var(--card-color);
            border-radius: 50%;
        }

        .feature-card p {
            font-size: 1rem;
            color: #d1d5db;
            line-height: 1.6;
            padding-left: 1.5rem;
        }

        /* Footer */
        footer {
            background: rgba(10, 10, 10, 0.9);
            backdrop-filter: blur(20px);
            color: #71717a;
            text-align: center;
            padding: 2rem;
            font-size: 0.875rem;
            border-top: 1px solid rgba(100, 100, 100, 0.1);
            margin-top: 4rem;
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .features {
                grid-template-columns: repeat(2, 1fr);
            }
            .feature-card:nth-child(3) {
                grid-column: span 2;
                max-width: 400px;
                margin: 0 auto;
            }
        }

        @media (max-width: 768px) {
            header h1 { font-size: 1.5rem; }
            .hero h2 { font-size: 2.5rem; }
            .hero p { font-size: 1.1rem; }
            .hero { padding: 3rem 1.5rem; }
            .features {
                grid-template-columns: 1fr;
                gap: 1.5rem;
                padding: 0 1rem;
            }
            .feature-card:nth-child(3) {
                grid-column: span 1;
                max-width: none;
            }
            .feature-card {
                padding: 1.5rem;
            }
        }

        @media (max-width: 480px) {
            .hero {
                padding: 2rem 1rem;
                margin: 2rem 1rem;
            }
            .hero h2 { font-size: 2rem; }
            .header-buttons {
                flex-direction: column;
                gap: 0.5rem;
            }
            .header-buttons button {
                padding: 0.5rem 1rem;
                font-size: 0.8rem;
            }
            .cta-button {
                padding: 0.875rem 2rem;
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>
<header>
    <div class="header-content">
        <h1>CollabSpace</h1>
        <div class="header-buttons">
            <button class="login-btn" onclick="window.location.href='login.jsp';">Login</button>
            <button class="signup-btn" onclick="window.location.href='signup.jsp';">Signup</button>
        </div>
    </div>
</header>

<section class="hero">
    <h2>Empower Your Productivity</h2>
    <p>CollabSpace brings task management, study resources, and time scheduling together in one seamless platform. Collaborate smarter, achieve more.</p>
    <button class="cta-button" onclick="window.location.href='signup.jsp';">Get Started</button>
</section>

<section class="features">
    <div class="feature-card">
        <h3>Task Manager</h3>
        <p>Create, assign, and track tasks with ease. Stay organized and keep your team on the same page with intuitive project management.</p>
    </div>
    <div class="feature-card">
        <h3>Study Hub</h3>
        <p>Upload documents, share notes, and collaborate on study materials effortlessly. Transform learning into a collaborative experience.</p>
    </div>
    <div class="feature-card">
        <h3>Time Scheduler</h3>
        <p>Plan your day, set reminders, and optimize your schedule for maximum productivity. Never miss a deadline again.</p>
    </div>
</section>

<footer>
    &copy; 2025 CollabSpace. All rights reserved.
</footer>
</body>
</html>