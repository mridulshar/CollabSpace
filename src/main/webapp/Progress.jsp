<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Progress</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            background-color: #1a1c20;
            color: #e0e0e0;
            font-family: 'Segoe UI', 'Roboto', 'Oxygen', 'Ubuntu', 'Cantarell', 'Fira Sans', 'Droid Sans', 'Helvetica Neue', sans-serif;
            margin: 0;
            padding: 0;
            min-height: 100vh;
            overflow-y: auto;
        }

        .main-content {
            margin-left: 280px;
            padding: 25px;
            min-height: 100vh;
            transition: margin-left 0.3s ease;
            max-width: 1200px;
            width: 100%;
            margin: 0 auto;
        }

        @media (max-width: 1024px) {
            .main-content {
                margin-left: 250px;
            }
        }

        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
                padding: 15px;
                padding-top: 60px;
            }
        }

        .welcome-message {
            margin-top: 0;
            margin-bottom: 30px;
            font-size: 1.5em;
            font-weight: 400;
            color: #ffffff;
            text-align: center;
            letter-spacing: 1px;
        }

        .box {
            background: #25292e;
            padding: 25px;
            margin: 15px 0;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            width: 100%;
        }

        .box:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
        }

        .box h3 {
            margin-top: 0;
            margin-bottom: 20px;
            color: #ffffff;
            font-size: 1.3em;
            font-weight: 400;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding-bottom: 10px;
        }

        .stats-container {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 25px;
            flex-wrap: nowrap;
            overflow-x: auto;
            padding-bottom: 10px;
        }

        .stat {
            flex: 1;
            min-width: 180px;
            text-align: center;
            background: #2b2e33;
            padding: 20px;
            border-radius: 10px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .stat:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
            background: #32363c;
        }

        .big-number {
            font-size: 2.5em;
            color: #fff;
            font-weight: 600;
            margin-bottom: 5px;
            display: block;
            transition: color 0.3s ease;
        }

        .stat div:last-child {
            font-size: 0.85em;
            color: #a0a0a0;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 500;
        }

        .stat-icon {
            font-size: 1.5em;
            margin-bottom: 10px;
        }

        .total-stat .stat-icon { color: #8a64e6; }
        .completed-stat .stat-icon { color: #28a745; }
        .upcoming-stat .stat-icon { color: #ffc107; }
        .events-stat .stat-icon { color: #ff6b6b; }
        .progress-rate-stat .stat-icon { color: #20c997; }

        .stat.total-stat .big-number { color: #8a64e6; }
        .stat.completed-stat .big-number { color: #28a745; }
        .stat.upcoming-stat .big-number { color: #ffc107; }
        .stat.events-stat .big-number { color: #ff6b6b; }
        .stat.progress-rate-stat .big-number { color: #20c997; }

        .activities-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }

        .activities-column {
            flex: 1;
            min-width: 0;
        }

        @media (max-width: 768px) {
            .activities-row {
                flex-direction: column;
            }
        }

        .task, .event {
            background: #2b2e33;
            padding: 15px;
            margin: 10px 0;
            border-radius: 8px;
            transition: all 0.3s ease;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .task:hover {
            background: #32363c;
            transform: translateX(5px);
        }

        .task-status {
            font-size: 1.2em;
            min-width: 20px;
            color: #28a745;
        }

        .task-completed {
            border-left-color: #28a745;
        }

        .task-pending {
            border-left-color: #ffc107;
        }

        .event {
            border-left: 4px solid #ff6b6b;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .event:hover {
            background: #32363c;
            transform: translateX(5px);
        }

        .event-title {
            font-size: 1.1em;
            font-weight: 600;
            color: #ffffff;
        }

        .event-date {
            font-size: 0.85em;
            color: #ff6b6b;
            font-weight: 500;
        }

        .event-description {
            font-size: 0.8em;
            color: #b0b0b0;
        }

        button {
            background: linear-gradient(45deg, #6a85b6, #bac8e0);
            color: #333;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1em;
            font-weight: bold;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            text-transform: uppercase;
            letter-spacing: 1px;
            display: block;
            margin: 0 auto;
        }

        button:hover {
            background: linear-gradient(45deg, #5c74a3, #aab4cb);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.3);
        }

        button:active {
            transform: translateY(0);
        }

        #debug {
            background: #1e2125;
            padding: 20px;
            border-radius: 8px;
            font-family: 'Courier New', monospace;
            font-size: 0.9em;
            max-height: 200px;
            overflow-y: auto;
            border: 1px solid #333;
            color: #999;
        }

        .loading {
            opacity: 0.7;
            pointer-events: none;
        }

        .success-message {
            color: #20c997;
            font-weight: bold;
        }

        .error-message {
            color: #dc3545;
            font-weight: bold;
        }

        .no-tasks {
            text-align: center;
            color: #555;
            font-style: italic;
            padding: 20px;
        }

        .debug-section {
            display: none;
        }

        .encouragement-message {
            background: linear-gradient(135deg, #3878b7, #1d5f99);
            color: white;
            padding: 15px 20px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 20px;
            font-weight: 500;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .encouragement-message i {
            margin-right: 8px;
            font-size: 1.1em;
        }

        .spinner {
            display: inline-block;
            width: 20px;
            height: 20px;
            border: 3px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: #fff;
            animation: spin 1s ease-in-out infinite;
            margin-right: 10px;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
<%
    String username = (String) session.getAttribute("username");
    if (username == null || username.isEmpty()) {
        username = "User";
    }
%>

<div class="main-content">
    <div class="welcome-message">Hi, <%= username %>! 👋 Track Your Progress</div>
    <div class="box">
        <h3><i class="fas fa-chart-bar"></i> Statistics</h3>
        <div class="stats-container">
            <div class="stat total-stat">
                <div class="stat-icon"><i class="fas fa-tasks"></i></div>
                <span class="big-number" id="total">0</span>
                <div>Total Tasks</div>
            </div>
            <div class="stat completed-stat">
                <div class="stat-icon"><i class="fas fa-check-circle"></i></div>
                <span class="big-number" id="done">0</span>
                <div>Completed</div>
            </div>
            <div class="stat upcoming-stat">
                <div class="stat-icon"><i class="fas fa-hourglass-half"></i></div>
                <span class="big-number" id="upcoming">0</span>
                <div>Pending</div>
            </div>
            <div class="stat events-stat">
                <div class="stat-icon"><i class="fas fa-calendar-day"></i></div>
                <span class="big-number" id="events">0</span>
                <div>Events</div>
            </div>
            <div class="stat progress-rate-stat">
                <div class="stat-icon"><i class="fas fa-chart-pie"></i></div>
                <span class="big-number" id="percent">0%</span>
                <div>Progress Rate</div>
            </div>
        </div>
        <button onclick="getData()" id="getData">
            <span id="buttonText">Get Data</span>
        </button>
    </div>

    <div class="activities-row">
        <div class="activities-column">
            <div class="box">
                <h3><i class="fas fa-trophy"></i> Recent Activities</h3>
                <div id="tasks">
                    <div class="no-tasks">Click "Get Data" to load your activities</div>
                </div>
            </div>
        </div>
        <div class="activities-column">
            <div class="box">
                <h3><i class="fas fa-calendar-alt"></i> Upcoming Events</h3>
                <div id="events-list">
                    <div class="no-tasks">Click "Get Data" to load upcoming events</div>
                </div>
            </div>
        </div>
    </div>

    <div class="box debug-section">
        <h3><i class="fas fa-bug"></i> Debug Information</h3>
        <div id="debug">Ready to fetch data...</div>
    </div>
</div>

<script>
    function log(msg) {
        const debugEl = document.getElementById('debug');
        const timestamp = new Date().toLocaleTimeString();
        debugEl.innerHTML += '<br><span style="color: #666">[' + timestamp + ']</span> ' + msg;
        debugEl.scrollTop = debugEl.scrollHeight;
        console.log(msg);
    }

    function setLoading(isLoading) {
        const button = document.getElementById('getData');
        const buttonText = document.getElementById('buttonText');

        if (isLoading) {
            button.classList.add('loading');
            buttonText.innerHTML = '<span class="spinner"></span>Loading...';
            button.disabled = true;
        } else {
            button.classList.remove('loading');
            buttonText.textContent = 'Get Data';
            button.disabled = false;
        }
    }

    function getData() {
        log('<span class="success-message">Starting data fetch...</span>');
        setLoading(true);

        const url = '${pageContext.request.contextPath}/ProgressDataServlet';
        log('Requesting URL: ' + url);

        fetch(url)
            .then(response => {
                log('Response received - Status: ' + response.status + ' (' + response.statusText + ')');
                if (!response.ok) {
                    throw new Error('HTTP ' + response.status + ': ' + response.statusText);
                }
                return response.text();
            })
            .then(text => {
                log('Response data received - Length: ' + text.length + ' characters');

                if (!text.trim()) {
                    throw new Error('Empty response received from server');
                }

                try {
                    const data = JSON.parse(text);
                    log('<span class="success-message">JSON parsed successfully</span>');
                    showData(data);
                } catch(e) {
                    log('<span class="error-message">JSON parse error: ' + e.message + '</span>');
                    log('Raw response preview: ' + text.substring(0, 200) + (text.length > 200 ? '...' : ''));
                    throw e;
                }
            })
            .catch(error => {
                log('<span class="error-message">Error occurred: ' + error.message + '</span>');
                showErrorState();
            })
            .finally(() => {
                setLoading(false);
            });
    }

    function showData(data) {
        if (data.status === 'success') {
            const tasks = data.tasks || [];
            const eventsObj = data.events || {};

            const events = [];
            let totalEventsCount = 0;

            for (const [date, eventList] of Object.entries(eventsObj)) {
                eventList.forEach(event => {
                    events.push({
                        ...event,
                        date: date,
                        title: event.text || 'Event',
                        description: event.priority ? 'Priority: ' + event.priority : ''
                    });
                });
                totalEventsCount += eventList.length;
            }

            const total = tasks.length;
            const done = tasks.filter(t => t.completed).length;
            const pending = tasks.filter(t => !t.completed).length;
            const percent = total > 0 ? Math.round((done/total)*100) : 0;

            animateNumber('total', total);
            animateNumber('done', done);
            animateNumber('upcoming', pending);
            animateNumber('events', totalEventsCount);
            document.getElementById('percent').textContent = percent + '%';

            const completedTasks = tasks.filter(t => t.completed).slice(0, 5);
            let tasksHtml = '';

            if (completedTasks.length === 0) {
                tasksHtml = '<div class="no-tasks"><i class="fas fa-rocket"></i> No completed tasks yet. Start completing some tasks to see your activities here!</div>';
            } else {
                tasksHtml = '<div class="encouragement-message"><i class="fas fa-medal"></i> Great job! You completed ' + done + ' task' + (done !== 1 ? 's' : '') + '. Keep doing! <i class="fas fa-hand-fist"></i></div>';

                completedTasks.forEach(task => {
                    const taskText = task.text || task.title || 'Completed Task';
                    tasksHtml += '<div class="task task-completed"><span class="task-status"><i class="fas fa-check-circle"></i></span><span>' + taskText + '</span></div>';
                });

                if (done > 5) {
                    tasksHtml += '<div style="text-align: center; color: #28a745; margin-top: 15px; font-weight: bold;">... and ' + (done - 5) + ' more completed tasks! Amazing progress! <i class="fas fa-star"></i></div>';
                }
            }

            document.getElementById('tasks').innerHTML = tasksHtml;

            let eventsHtml = '';
            const upcomingEvents = events.slice(0, 5);

            if (upcomingEvents.length === 0) {
                eventsHtml = '<div class="no-tasks"><i class="far fa-calendar-times"></i> No upcoming events scheduled.</div>';
            } else {
                upcomingEvents.forEach(event => {
                    eventsHtml += '<div class="event">';
                    eventsHtml += '<div class="event-title">' + (event.title || event.text || 'Event') + '</div>';
                    eventsHtml += '<div class="event-date"><i class="far fa-calendar-alt"></i> ' + (event.date !== 'No Date' ? event.date : 'Date TBD') + '</div>';
                    if (event.description) {
                        eventsHtml += '<div class="event-description">' + event.description + '</div>';
                    }
                    eventsHtml += '</div>';
                });

                if (totalEventsCount > 5) {
                    eventsHtml += '<div style="text-align: center; color: #ff6b6b; margin-top: 15px; font-weight: bold;">... and ' + (totalEventsCount - 5) + ' more events coming up! <i class="fas fa-calendar-day"></i></div>';
                }
            }

            document.getElementById('events-list').innerHTML = eventsHtml;

            log('<span class="success-message">Data displayed successfully - ' + total + ' total tasks, ' + done + ' completed, ' + pending + ' pending, ' + totalEventsCount + ' events</span>');
        } else {
            const errorMsg = data.error || data.message || 'Unknown server error';
            log('<span class="error-message">Error occurred: ' + error.message + '</span>');
            showErrorState();
        }
    }

    function animateNumber(elementId, targetNumber) {
        const element = document.getElementById(elementId);
        const currentNumber = parseInt(element.textContent) || 0;
        const increment = targetNumber > currentNumber ? 1 : -1;
        const duration = 1000;
        const steps = Math.abs(targetNumber - currentNumber);
        const stepDuration = steps > 0 ? duration / steps : 0;

        if (steps === 0) return;

        let current = currentNumber;
        const timer = setInterval(() => {
            current += increment;
            element.textContent = current;

            if (current === targetNumber) {
                clearInterval(timer);
            }
        }, stepDuration);
    }

    function showErrorState() {
        document.getElementById('total').textContent = '?';
        document.getElementById('done').textContent = '?';
        document.getElementById('upcoming').textContent = '?';
        document.getElementById('events').textContent = '?';
        document.getElementById('percent').textContent = '?%';
        document.getElementById('tasks').innerHTML = '<div class="no-tasks" style="color: #dc3545;"><i class="fas fa-exclamation-triangle"></i> Failed to load your activities. Please try again.</div>';
        document.getElementById('events-list').innerHTML = '<div class="no-tasks" style="color: #dc3545;"><i class="fas fa-exclamation-triangle"></i> Failed to load events. Please try again.</div>';
    }

    window.addEventListener('load', function() {
        setTimeout(() => {
            log('Auto-loading data...');
            getData();
        }, 1000);
    });

    document.addEventListener('keydown', function(event) {
        if ((event.ctrlKey || event.metaKey) && event.key === 'r') {
            event.preventDefault();
            getData();
        }
    });
</script>
</body>
</html>