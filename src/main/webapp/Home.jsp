<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String rawUsername = (String) session.getAttribute("username");
    if (rawUsername == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String safeUsername = rawUsername
            .replace("&","&amp;")
            .replace("<","&lt;")
            .replace(">","&gt;")
            .replace("\"","&quot;")
            .replace("'","&#x27;")
            .replace("/","&#x2F;");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>CollabSpace</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Helvetica Neue', Arial, sans-serif;
            background: linear-gradient(135deg, #1a1b26 0%, #24273a 100%);
            color: #a9b1d6;
            display: flex;
            height: 100vh;
            overflow: hidden;
        }

        /* Sidebar Styles */
        aside {
            width: 260px;
            background: linear-gradient(180deg, #16161e 0%, #1a1a2e 100%);
            border-right: 1px solid #2a2a37;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.3);
            display: flex;
            flex-direction: column;
            transition: width 0.3s ease, transform 0.3s ease;
            position: relative;
            flex-shrink: 0;
        }

        aside.collapsed {
            width: 70px;
        }

        .sidebar-header {
            padding: 1.5rem 1rem;
            border-bottom: 1px solid #2a2a37;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-shrink: 0;
            background: rgba(255, 255, 255, 0.02);
        }

        .logo {
            font-size: 1.4rem;
            font-weight: 700;
            color: #ffffff;
            transition: opacity 0.3s ease;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        aside.collapsed .logo {
            opacity: 0;
            pointer-events: none;
        }

        .toggle-btn {
            background: linear-gradient(135deg, #2a2a37 0%, #3a3a47 100%);
            border: 1px solid #3a3a47;
            color: #a9b1d6;
            font-size: 0.875rem;
            cursor: pointer;
            padding: 0.5rem;
            border-radius: 0.5rem;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 2rem;
            height: 2rem;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
        }

        .toggle-btn:hover {
            background: linear-gradient(135deg, #3a3a47 0%, #4a4a57 100%);
            color: #ffffff;
            transform: scale(1.05);
        }

        aside.collapsed .toggle-btn {
            display: none;
        }

        /* Floating toggle button when collapsed */
        .floating-toggle {
            position: fixed;
            top: 1rem;
            left: 1rem;
            z-index: 1001;
            background: linear-gradient(135deg, #16161e 0%, #2a2a37 100%);
            border: 1px solid #3a3a47;
            color: #a9b1d6;
            font-size: 0.875rem;
            cursor: pointer;
            padding: 0.75rem;
            border-radius: 0.6rem;
            transition: all 0.2s ease;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.4);
            display: none;
        }

        .floating-toggle:hover {
            background: linear-gradient(135deg, #2a2a37 0%, #3a3a47 100%);
            color: #ffffff;
            transform: scale(1.1);
        }

        .floating-toggle.show {
            display: block;
        }

        /* Navigation Styles */
        .nav-section {
            flex: 1;
            padding: 1.5rem 0;
            overflow-y: auto;
        }

        nav {
            padding: 0 0.75rem;
        }

        nav a {
            display: flex;
            align-items: center;
            justify-content: flex-start;
            color: #a9b1d6;
            text-decoration: none;
            padding: 0.875rem 1.25rem;
            margin: 0.25rem 0;
            border-radius: 0.75rem;
            transition: all 0.3s ease;
            font-size: 0.9rem;
            font-weight: 500;
            position: relative;
            border: 1px solid transparent;
            backdrop-filter: blur(10px);
        }

        aside.collapsed nav a {
            justify-content: center;
            padding: 0.875rem;
        }

        nav a:hover {
            background: linear-gradient(135deg, rgba(61, 89, 161, 0.15) 0%, rgba(103, 126, 234, 0.15) 100%);
            color: #ffffff;
            border-color: rgba(61, 89, 161, 0.4);
            transform: translateX(4px);
            box-shadow: 0 4px 12px rgba(61, 89, 161, 0.2);
        }

        nav a.active {
            background: linear-gradient(135deg, rgba(61, 89, 161, 0.25) 0%, rgba(103, 126, 234, 0.25) 100%);
            color: #ffffff;
            border-color: #3d59a1;
            box-shadow: 0 4px 16px rgba(61, 89, 161, 0.3);
            transform: translateX(2px);
        }

        nav a.active:hover {
            transform: translateX(2px);
            background: linear-gradient(135deg, rgba(61, 89, 161, 0.35) 0%, rgba(103, 126, 234, 0.35) 100%);
        }

        /* Enhanced special styling for important buttons */
        nav a[data-page="quiz"] {
            position: relative;
            overflow: hidden;
        }

        nav a[data-page="quiz"]::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 4px;
            height: 24px;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            border-radius: 0 3px 3px 0;
            opacity: 0.8;
        }

        nav a[data-page="taskmanager"] {
            position: relative;
            overflow: hidden;
        }

        nav a[data-page="taskmanager"]::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 4px;
            height: 24px;
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            border-radius: 0 3px 3px 0;
            opacity: 0.8;
        }

        aside.collapsed nav a::before {
            display: none;
        }

        nav a i {
            margin-right: 0.875rem;
            font-size: 1.1rem;
            width: 1.5rem;
            text-align: center;
            flex-shrink: 0;
        }

        aside.collapsed nav a i {
            margin-right: 0;
        }

        .nav-text {
            transition: opacity 0.3s ease;
            white-space: nowrap;
            font-weight: 500;
        }

        aside.collapsed .nav-text {
            display: none;
        }

        /* Profile Section */
        .profile-section {
            padding: 1rem 0.75rem;
            border-top: 1px solid #2a2a37;
            flex-shrink: 0;
            background: rgba(255, 255, 255, 0.02);
        }

        .profile-link {
            display: flex;
            align-items: center;
            justify-content: flex-start;
            color: #a9b1d6;
            text-decoration: none;
            padding: 0.875rem 1.25rem;
            border-radius: 0.75rem;
            transition: all 0.3s ease;
            font-size: 0.9rem;
            font-weight: 500;
            border: 1px solid transparent;
            margin-bottom: 0.5rem;
        }

        aside.collapsed .profile-link {
            justify-content: center;
            padding: 0.875rem;
        }

        .profile-link:hover {
            background: linear-gradient(135deg, rgba(61, 89, 161, 0.15) 0%, rgba(103, 126, 234, 0.15) 100%);
            color: #ffffff;
            border-color: rgba(61, 89, 161, 0.4);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(61, 89, 161, 0.2);
        }

        .profile-link.active {
            background: linear-gradient(135deg, rgba(61, 89, 161, 0.25) 0%, rgba(103, 126, 234, 0.25) 100%);
            color: #ffffff;
            border-color: #3d59a1;
            box-shadow: 0 4px 16px rgba(61, 89, 161, 0.3);
        }

        .profile-avatar {
            width: 1.75rem;
            height: 1.75rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            margin-right: 0.875rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.8rem;
            font-weight: 700;
            color: #ffffff;
            flex-shrink: 0;
            box-shadow: 0 2px 8px rgba(102, 126, 234, 0.3);
        }

        aside.collapsed .profile-avatar {
            margin-right: 0;
        }

        .logout-link {
            display: flex;
            align-items: center;
            justify-content: flex-start;
            color: #f87171;
            text-decoration: none;
            padding: 0.75rem 1.25rem;
            border-radius: 0.75rem;
            transition: all 0.3s ease;
            font-size: 0.9rem;
            border: 1px solid transparent;
        }

        aside.collapsed .logout-link {
            justify-content: center;
            padding: 0.875rem;
        }

        .logout-link:hover {
            background: linear-gradient(135deg, rgba(248, 113, 113, 0.15) 0%, rgba(239, 68, 68, 0.15) 100%);
            color: #ef4444;
            border-color: rgba(248, 113, 113, 0.4);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(248, 113, 113, 0.2);
        }

        .logout-link i {
            margin-right: 0.875rem;
            font-size: 1.1rem;
            width: 1.5rem;
            text-align: center;
        }

        aside.collapsed .logout-link i {
            margin-right: 0;
        }

        aside.collapsed .logout-link .nav-text {
            display: none;
        }

        /* Main Content Styles */
        main {
            flex: 1;
            background: linear-gradient(135deg, #1a1b26 0%, #24273a 100%);
            display: flex;
            flex-direction: column;
            transition: margin-left 0.3s ease;
            overflow: hidden;
            min-width: 0;
        }

        .main-content-wrapper {
            flex: 1;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            background: rgba(255, 255, 255, 0.01);
            backdrop-filter: blur(20px);
        }

        #content-container {
            flex: 1;
            overflow-y: auto;
            height: 100%;
        }

        /* Loading State */
        .loading {
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100%;
            color: #6b7280;
            flex-direction: column;
            gap: 1.5rem;
        }

        .loading-spinner {
            width: 2.5rem;
            height: 2.5rem;
            border: 3px solid #2a2a37;
            border-top: 3px solid #3d59a1;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .loading p {
            font-size: 1.1rem;
            font-weight: 500;
        }

        /* Error State */
        .error-content {
            padding: 3rem;
            text-align: center;
            color: #f87171;
        }

        .error-content h2 {
            margin-bottom: 1rem;
            color: #ffffff;
            font-size: 1.5rem;
        }

        .error-content button {
            background: linear-gradient(135deg, #3d59a1 0%, #4a6cb8 100%);
            color: #ffffff;
            border: none;
            padding: 0.875rem 2rem;
            border-radius: 0.75rem;
            cursor: pointer;
            margin-top: 1.5rem;
            transition: all 0.3s ease;
            font-weight: 500;
            box-shadow: 0 4px 12px rgba(61, 89, 161, 0.3);
        }

        .error-content button:hover {
            background: linear-gradient(135deg, #2d4a91 0%, #3a5aa8 100%);
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(61, 89, 161, 0.4);
        }

        /* Responsive */
        @media (max-width: 768px) {
            aside {
                position: absolute;
                z-index: 1000;
                height: 100vh;
            }

            aside.collapsed {
                transform: translateX(-100%);
            }

            .floating-toggle.show {
                display: block;
            }
        }

        /* Smooth transitions for all interactive elements */
        * {
            transition: color 0.2s ease, background-color 0.2s ease, border-color 0.2s ease;
        }

        /* Subtle animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        nav a, .profile-link, .logout-link {
            animation: fadeIn 0.5s ease-out;
        }

        nav a:nth-child(1) { animation-delay: 0.1s; }
        nav a:nth-child(2) { animation-delay: 0.2s; }
        nav a:nth-child(3) { animation-delay: 0.3s; }
        nav a:nth-child(4) { animation-delay: 0.4s; }
    </style>
</head>
<body>

<button class="floating-toggle" id="floating-toggle" onclick="toggleSidebar()">
    <i class="fas fa-bars"></i>
</button>

<aside id="sidebar">
    <div class="sidebar-header">
        <div class="logo">CollabSpace</div>
        <button class="toggle-btn" onclick="toggleSidebar()">
            <i class="fas fa-angle-double-left"></i>
        </button>
    </div>

    <div class="nav-section">
        <nav>
            <a href="#progress" data-page="progress" class="active">
                <i class="fas fa-chart-line"></i>
                <span class="nav-text">Progress</span>
            </a>

            <a href="#quiz" data-page="quiz">
                <i class="fas fa-brain"></i>
                <span class="nav-text">AI Quiz</span>
            </a>

            <a href="#study" data-page="study">
                <i class="fas fa-book-open"></i>
                <span class="nav-text">Study Materials</span>
            </a>

            <a href="#taskmanager" data-page="taskmanager">
                <i class="fas fa-clipboard-check"></i>
                <span class="nav-text">Task & Schedule</span>
            </a>
        </nav>
    </div>

    <div class="profile-section">
        <a href="#profile" class="profile-link" data-page="profile">
            <div class="profile-avatar">
                <%= safeUsername.substring(0, 1).toUpperCase() %>
            </div>
            <span class="nav-text">Profile</span>
        </a>

        <a href="logout" class="logout-link">
            <i class="fas fa-sign-out-alt"></i>
            <span class="nav-text">Logout</span>
        </a>
    </div>
</aside>

<main id="main-content">
    <div class="main-content-wrapper">
        <div class="loading" id="loading-state">
            <div class="loading-spinner"></div>
            <p>Loading Dashboard...</p>
        </div>
        <div id="content-container" style="display: none;"></div>
    </div>
</main>

<script>
    (function() {
        const contentContainer = document.getElementById('content-container');
        const loadingState = document.getElementById('loading-state');
        const sidebar = document.getElementById('sidebar');
        const toggleBtn = document.querySelector('.toggle-btn i');
        const floatingToggle = document.getElementById('floating-toggle');
        const navLinks = document.querySelectorAll('nav a[data-page], .profile-link[data-page]');

        const pageToUrl = {
            progress: 'Progress.jsp',
            quiz: 'Quiz.jsp',
            study: 'study.jsp',
            taskmanager: 'taskmanager.jsp',
            profile: 'Profile.jsp'
        };

        const pageLoadingMessages = {
            progress: 'Loading Progress Dashboard...',
            quiz: 'Loading AI Quiz Generator...',
            study: 'Loading Study Materials...',
            taskmanager: 'Loading Task Manager & Scheduler...',
            profile: 'Loading Profile...'
        };

        function showError(message) {
            contentContainer.innerHTML = `
                <div class="error-content">
                    <h2>Error Loading Page</h2>
                    <p>${message}</p>
                    <button onclick="location.reload()">Retry</button>
                </div>
            `;
        }

        function loadContent(page) {
            const url = pageToUrl[page];
            if (!url) {
                showError('The requested page is not available.');
                loadingState.style.display = 'none';
                contentContainer.style.display = 'block';
                return;
            }

            // Update loading message
            const loadingText = loadingState.querySelector('p');
            loadingText.textContent = pageLoadingMessages[page] || 'Loading...';

            // Show loading
            loadingState.style.display = 'flex';
            contentContainer.style.display = 'none';

            fetch(url)
                .then(response => {
                    if (!response.ok) {
                        throw new Error(`HTTP ${response.status}: ${response.statusText}`);
                    }
                    return response.text();
                })
                .then(html => {
                    contentContainer.innerHTML = html;
                    loadingState.style.display = 'none';
                    contentContainer.style.display = 'block';

                    // Find and execute scripts in the loaded HTML
                    const scripts = contentContainer.querySelectorAll('script');
                    scripts.forEach(script => {
                        const newScript = document.createElement('script');
                        if (script.src) {
                            newScript.src = script.src;
                        } else {
                            newScript.textContent = script.textContent;
                        }
                        document.body.appendChild(newScript);
                        // Clean up inline scripts immediately
                        if (!script.src) {
                            document.body.removeChild(newScript);
                        }
                    });
                })
                .catch(error => {
                    console.error('Error loading page:', error);
                    showError('Unable to load the requested page. Please try again.');
                    loadingState.style.display = 'none';
                    contentContainer.style.display = 'block';
                });
        }

        // Handle navigation clicks
        document.addEventListener('click', e => {
            const link = e.target.closest('[data-page]');
            if (!link) return;
            e.preventDefault();

            // Update active state
            navLinks.forEach(l => l.classList.remove('active'));
            link.classList.add('active');

            const page = link.getAttribute('data-page');
            loadContent(page);

            // Auto-collapse sidebar on mobile after selection
            if (window.innerWidth <= 768) {
                sidebar.classList.add('collapsed');
                toggleBtn.classList.remove('fa-angle-double-left');
                toggleBtn.classList.add('fa-angle-double-right');
                floatingToggle.classList.add('show');
            }
        });

        // Toggle sidebar function
        window.toggleSidebar = function() {
            sidebar.classList.toggle('collapsed');

            if (sidebar.classList.contains('collapsed')) {
                toggleBtn.classList.remove('fa-angle-double-left');
                toggleBtn.classList.add('fa-angle-double-right');
                floatingToggle.classList.add('show');
                sidebar.style.transform = '';
            } else {
                toggleBtn.classList.remove('fa-angle-double-right');
                toggleBtn.classList.add('fa-angle-double-left');
                floatingToggle.classList.remove('show');
                sidebar.style.transform = '';
            }
        };

        // Load Progress dashboard by default on page load
        window.addEventListener('DOMContentLoaded', () => {
            loadContent("progress");
        });

        // Handle responsive sidebar
        function handleResize() {
            if (window.innerWidth <= 768) {
                if (!sidebar.classList.contains('collapsed')) {
                    sidebar.classList.add('collapsed');
                    toggleBtn.classList.remove('fa-angle-double-left');
                    toggleBtn.classList.add('fa-angle-double-right');
                    floatingToggle.classList.add('show');
                }
            } else {
                sidebar.style.transform = '';
            }
        }

        window.addEventListener('resize', handleResize);
        handleResize(); // Initial check
    })();
</script>

</body>
</html>