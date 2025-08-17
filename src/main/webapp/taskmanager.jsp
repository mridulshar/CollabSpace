<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="globalheader.jsp" %>

<style>
    /* Main Body & Scrollbar */
    .task-manager-body {
        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Helvetica Neue', Arial, sans-serif;
        color: #a9b1d6;
        padding: 2rem;
        height: 100%;
        overflow-y: auto;
        background-color: #1a1b26;
        max-width: 1200px; /* Wider layout for columns */
        margin: 0 auto;
        -ms-overflow-style: none;
        scrollbar-width: none;
    }

    .task-manager-body::-webkit-scrollbar {
        display: none;
    }

    h1, h2 {
        text-align: center;
        margin-bottom: 0.5rem;
        color: #ffffff;
        font-weight: 600;
    }

    h1 + p {
        text-align: center;
        color: #a9b1d6;
        margin-bottom: 2rem;
        font-size: 0.875rem;
    }

    h2 {
        margin-top: 1.5rem;
        margin-bottom: 1rem;
        font-size: 1.25rem;
        text-align: left;
        padding-left: 1rem;
    }

    /* Loading indicator */
    .loading {
        text-align: center;
        color: #a9b1d6;
        padding: 2rem;
    }

    .loading::after {
        content: "...";
        animation: dots 1.5s steps(5, end) infinite;
    }

    @keyframes dots {
        0%, 20% { color: rgba(169, 177, 214, 0.4); }
        40% { color: rgba(169, 177, 214, 0.7); }
        60% { color: #a9b1d6; }
        80%, 100% { color: rgba(169, 177, 214, 0.4); }
    }

    /* Task Manager Styles */
    .task-list-card {
        background: #16161e;
        padding: 1rem;
        border-radius: 0.75rem;
        box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        margin-bottom: 2rem;
    }

    .task-form {
        display: flex;
        gap: 0.75rem;
        margin-bottom: 2.5rem;
    }

    .task-form input[type="text"] {
        flex: 1;
        padding: 0.75rem 1rem;
        border-radius: 0.5rem;
        border: 1px solid #2a2a37;
        background: #1a1b26;
        color: #a9b1d6;
        font-size: 1rem;
        transition: border-color 0.2s ease, box-shadow 0.2s ease;
    }

    .task-form input[type="text"]:focus {
        outline: none;
        border-color: #3d59a1;
        box-shadow: 0 0 0 2px rgba(61, 89, 161, 0.5);
    }

    .task-form button {
        padding: 0.75rem 1.5rem;
        border: none;
        border-radius: 0.5rem;
        background: #3d59a1;
        color: #ffffff;
        cursor: pointer;
        font-size: 1rem;
        font-weight: 500;
        transition: background-color 0.2s ease;
    }

    .task-form button:hover {
        background: #2d4a91;
    }

    .task-form .priority-select {
        padding: 0.75rem;
        border-radius: 0.5rem;
        border: 1px solid #2a2a37;
        background: #1a1b26;
        color: #a9b1d6;
        cursor: pointer;
    }

    .task-list {
        list-style: none;
        padding: 0;
    }

    .empty-state {
        text-align: center;
        color: #6b7280;
        padding: 2rem 0;
        font-style: italic;
    }

    li {
        background: #1a1b26;
        padding: 1rem;
        border-radius: 0.5rem;
        margin-bottom: 0.75rem;
        display: flex;
        align-items: center;
        border: 1px solid #2a2a37;
        transition: background-color 0.2s ease;
        position: relative;
    }

    li:hover {
        background: #1e1f2b;
    }

    li input[type="checkbox"] {
        appearance: none;
        width: 1.25rem;
        height: 1.25rem;
        border: 2px solid #a9b1d6;
        border-radius: 0.25rem;
        cursor: pointer;
        display: grid;
        place-content: center;
        transition: all 0.2s ease;
    }

    li input[type="checkbox"]::before {
        content: "";
        width: 0.65rem;
        height: 0.65rem;
        transform: scale(0);
        transition: transform 0.2s ease;
        box-shadow: inset 1em 1em #ffffff;
        clip-path: polygon(14% 44%, 0 65%, 50% 100%, 100% 16%, 80% 0%, 43% 62%);
        background-color: #3d59a1;
    }

    li input[type="checkbox"]:checked {
        background-color: #3d59a1;
        border-color: #3d59a1;
    }

    li input[type="checkbox"]:checked::before {
        transform: scale(1);
    }

    li span {
        flex: 1;
        margin-left: 1rem;
        font-size: 1rem;
    }

    li.completed span {
        text-decoration: line-through;
        color: #6b7280;
    }

    .delete-btn {
        background: none;
        border: none;
        color: #f87171;
        font-size: 1.2rem;
        cursor: pointer;
        padding: 0.25rem;
        transition: color 0.2s ease;
    }

    .delete-btn:hover {
        color: #ef4444;
    }

    .task-color-bar {
        position: absolute;
        left: 0;
        top: 0;
        bottom: 0;
        width: 6px;
        border-radius: 0.5rem 0 0 0.5rem;
    }

    /* --- NEW LAYOUT & SCHEDULER STYLES --- */
    .scheduler-section {
        margin-top: 3rem;
    }

    .scheduler-grid-layout {
        display: grid;
        grid-template-columns: 3fr 2fr; /* 60% for calendar, 40% for events list */
        gap: 2rem;
        background: #16161e;
        padding: 1.5rem;
        border-radius: 0.75rem;
        box-shadow: 0 4px 12px rgba(0,0,0,0.3);
    }

    @media (max-width: 1024px) {
        .scheduler-grid-layout {
            grid-template-columns: 1fr;
        }
    }

    .calendar-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 1.5rem;
    }

    .calendar-nav-btn {
        background: #2a2a37;
        border: none;
        color: #a9b1d6;
        font-size: 1.2rem;
        cursor: pointer;
        width: 2.5rem;
        height: 2.5rem;
        border-radius: 50%;
        transition: background-color 0.2s ease;
    }

    .calendar-nav-btn:hover {
        background: #3d59a1;
        color: #fff;
    }

    #monthYear {
        font-size: 1.5rem;
        font-weight: 600;
        color: #fff;
    }

    .calendar-grid {
        display: grid;
        grid-template-columns: repeat(7, 1fr);
        gap: 0.5rem;
    }

    .calendar-day, .weekday {
        text-align: center;
        padding: 0.5rem;
        border-radius: 0.5rem;
    }

    .weekday {
        font-weight: 600;
        color: #6b7280;
    }

    .calendar-day {
        cursor: pointer;
        transition: background-color 0.2s ease, border-color 0.2s ease;
        position: relative;
        min-height: 80px;
        display: flex;
        flex-direction: column;
        align-items: center;
        border: 2px solid transparent;
    }

    .calendar-day:not(.past-day):hover {
        background-color: #1e1f2b;
    }

    .calendar-day.selected {
        border-color: #3d59a1;
        background-color: #1e1f2b;
    }

    .calendar-day.past-day {
        cursor: not-allowed;
        opacity: 0.5;
    }

    .day-number {
        font-size: 1rem;
        margin-bottom: 0.25rem;
    }

    .calendar-day.other-month .day-number {
        color: #4a4a5a;
    }

    .calendar-day.today .day-number {
        background-color: #3d59a1;
        color: #fff;
        border-radius: 50%;
        width: 1.75rem;
        height: 1.75rem;
        display: inline-flex;
        align-items: center;
        justify-content: center;
    }

    .event-dot {
        width: 6px;
        height: 6px;
        border-radius: 50%;
        margin: 1px;
    }

    .events-container {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        margin-top: 4px;
    }

    /* Event Display List */
    .events-display-container {
        padding: 1rem;
        background: #1a1b26;
        border-radius: 0.5rem;
    }

    #eventListHeader {
        color: #fff;
        font-size: 1.25rem;
        margin-bottom: 1rem;
    }

    #eventList {
        list-style: none;
        padding: 0;
    }

    .event-item {
        padding: 0.75rem;
        border-radius: 0.5rem;
        margin-bottom: 0.5rem;
        display: flex;
        align-items: center;
        gap: 0.75rem;
        background: #16161e;
    }

    .event-item-color {
        width: 8px;
        height: 8px;
        border-radius: 50%;
    }

    /* Event delete button style */
    .event-item .delete-btn {
        margin-left: auto;
        font-size: 1rem;
    }

    #noEventsMessage {
        color: #6b7280;
        text-align: center;
        padding: 2rem 0;
    }

    /* Modal Styles */
    .modal-overlay {
        position: fixed;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background: rgba(0,0,0,0.7);
        display: flex;
        align-items: center;
        justify-content: center;
        z-index: 1000;
        opacity: 0;
        pointer-events: none;
        transition: opacity 0.3s ease;
    }

    .modal-overlay.show {
        opacity: 1;
        pointer-events: all;
    }

    .modal-content {
        background: #1e1f2b;
        padding: 2rem;
        border-radius: 0.75rem;
        width: 90%;
        max-width: 400px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.5);
    }

    .modal-content h3 {
        margin-bottom: 1.5rem;
    }

    .modal-content input, .modal-content select {
        width: 100%;
        padding: 0.75rem 1rem;
        border-radius: 0.5rem;
        border: 1px solid #2a2a37;
        background: #1a1b26;
        color: #a9b1d6;
        font-size: 1rem;
        margin-bottom: 1rem;
    }

    .modal-buttons {
        display: flex;
        justify-content: flex-end;
        gap: 0.75rem;
    }

    .modal-buttons button {
        padding: 0.5rem 1rem;
        border-radius: 0.5rem;
        cursor: pointer;
        border: none;
    }

    .save-btn {
        background: #3d59a1;
        color: #fff;
    }

    .cancel-btn {
        background: #2a2a37;
        color: #a9b1d6;
    }

    /* Error message styles */
    .error-message {
        background: #2d1b1b;
        border: 1px solid #e06c75;
        color: #e06c75;
        padding: 1rem;
        border-radius: 0.5rem;
        margin-bottom: 1rem;
        text-align: center;
    }

    /* New style for timestamps */
    .task-timestamp {
        font-size: 0.75rem;
        color: #6b7280;
        margin-left: auto;
        padding-left: 1rem;
        white-space: nowrap;
        text-align: right;
    }
</style>

<div class="task-manager-body">
    <h1>Task & Schedule Manager</h1>
    <p>Organize your tasks and plan your schedule efficiently</p>

    <div class="task-form">
        <input id="taskInput" type="text" placeholder="Enter a new task..." />
        <select id="taskPriority" class="priority-select">
            <option value="high">High</option>
            <option value="medium" selected>Medium</option>
            <option value="low">Low</option>
        </select>
        <button id="addTaskBtn">Add</button>
    </div>

    <div class="task-list-card">
        <h2>Ongoing Tasks</h2>
        <ul id="ongoingList" class="task-list">
            <div class="loading">Loading tasks</div>
        </ul>
    </div>

    <div class="task-list-card">
        <h2>Completed Tasks</h2>
        <ul id="completedList" class="task-list">
            <div class="loading">Loading tasks</div>
        </ul>
    </div>

    <div class="scheduler-section">
        <h2 style="text-align:center; padding: 0; margin-bottom: 1.5rem;">My Schedule</h2>
        <div class="scheduler-grid-layout">
            <div class="calendar-container">
                <div class="calendar-header">
                    <button id="prevMonthBtn" class="calendar-nav-btn">‹</button>
                    <h3 id="monthYear" style="margin:0; text-align: center;"></h3>
                    <button id="nextMonthBtn" class="calendar-nav-btn">›</button>
                </div>
                <div class="calendar-grid weekdays">
                    <div class="weekday">Sun</div>
                    <div class="weekday">Mon</div>
                    <div class="weekday">Tue</div>
                    <div class="weekday">Wed</div>
                    <div class="weekday">Thu</div>
                    <div class="weekday">Fri</div>
                    <div class="weekday">Sat</div>
                </div>
                <div class="calendar-grid" id="calendarDays"></div>
            </div>

            <div class="events-display-container">
                <h3 id="eventListHeader">Events</h3>
                <ul id="eventList">
                    <div class="loading">Loading events</div>
                </ul>
                <p id="noEventsMessage" style="display: none;">No events for this day.</p>
            </div>
        </div>
    </div>
</div>

<div class="modal-overlay" id="eventModal">
    <div class="modal-content">
        <h3 id="modalTitle">Add Event</h3>
        <input type="text" id="eventInput" placeholder="Event name...">
        <select id="eventPriority" class="priority-select">
            <option value="high">High</option>
            <option value="medium" selected>Medium</option>
            <option value="low">Low</option>
        </select>
        <div class="modal-buttons">
            <button id="cancelEventBtn" class="cancel-btn">Cancel</button>
            <button id="saveEventBtn" class="save-btn">Save</button>
        </div>
    </div>
</div>

<script>
    (function initTaskManagerAndScheduler() {
        // --- ELEMENTS ---
        const taskInput = document.getElementById("taskInput");
        const addTaskBtn = document.getElementById("addTaskBtn");
        const ongoingList = document.getElementById("ongoingList");
        const completedList = document.getElementById("completedList");
        const taskPrioritySelect = document.getElementById("taskPriority");
        const monthYearEl = document.getElementById("monthYear");
        const calendarDaysEl = document.getElementById("calendarDays");
        const prevMonthBtn = document.getElementById("prevMonthBtn");
        const nextMonthBtn = document.getElementById("nextMonthBtn");
        const eventModal = document.getElementById("eventModal");
        const modalTitle = document.getElementById("modalTitle");
        const eventInput = document.getElementById("eventInput");
        const eventPriority = document.getElementById("eventPriority");
        const saveEventBtn = document.getElementById("saveEventBtn");
        const cancelEventBtn = document.getElementById("cancelEventBtn");
        const eventListHeader = document.getElementById("eventListHeader");
        const eventList = document.getElementById("eventList");
        const noEventsMessage = document.getElementById("noEventsMessage");

        let currentDate = new Date();
        let events = {};
        let selectedDateStr = null;
        let isDataLoaded = false;

        const priorityColors = {
            'high': '#e06c75', // Red
            'medium': '#e5c07b', // Yellow
            'low': '#98c379' // Green
        };

        // --- SERVER COMMUNICATION ---
        const servletUrl = 'TaskServlet';
        const fetchServletUrl = 'TaskFetchServlet';

        function showError(message) {
            const errorDiv = document.createElement('div');
            errorDiv.className = 'error-message';
            errorDiv.textContent = message;

            const firstCard = document.querySelector('.task-list-card');
            firstCard.parentNode.insertBefore(errorDiv, firstCard);

            // Remove error message after 5 seconds
            setTimeout(() => {
                if (errorDiv.parentNode) {
                    errorDiv.parentNode.removeChild(errorDiv);
                }
            }, 5000);
        }

        function showEmptyState(container, message) {
            const emptyDiv = document.createElement('div');
            emptyDiv.className = 'empty-state';
            emptyDiv.textContent = message;
            container.appendChild(emptyDiv);
        }

        async function fetchData() {
            console.log('Fetching data from server...');

            try {
                const response = await fetch(fetchServletUrl, {
                    method: 'GET',
                    headers: {
                        'Cache-Control': 'no-cache',
                        'Pragma': 'no-cache'
                    }
                });

                if (!response.ok) {
                    throw new Error(`Server responded with status: ${response.status}`);
                }

                const data = await response.json();
                console.log('Data received from server:', data);

                // Clear existing content and loading indicators
                ongoingList.innerHTML = '';
                completedList.innerHTML = '';

                if (data.tasks && Array.isArray(data.tasks)) {
                    console.log(`Processing ${data.tasks.length} tasks`);

                    let ongoingCount = 0;
                    let completedCount = 0;

                    data.tasks.forEach(task => {
                        // Ensure we have valid task data
                        if (!task.text || task.id === undefined) {
                            console.warn('Invalid task data:', task);
                            return;
                        }

                        // Pass all data to the new function
                        const taskEl = createTaskElement(task.id, task.text, task.priority, task.completed);
                        if (task.completed) {
                            completedList.appendChild(taskEl);
                            completedCount++;
                        } else {
                            ongoingList.appendChild(taskEl);
                            ongoingCount++;
                        }
                    });

                    // Show empty states if no tasks
                    if (ongoingCount === 0) {
                        showEmptyState(ongoingList, 'No ongoing tasks yet. Add one above!');
                    }
                    if (completedCount === 0) {
                        showEmptyState(completedList, 'No completed tasks yet.');
                    }

                    console.log(`Loaded ${ongoingCount} ongoing tasks and ${completedCount} completed tasks`);
                } else {
                    console.log('No tasks found in response or invalid task data');
                    showEmptyState(ongoingList, 'No ongoing tasks yet. Add one above!');
                    showEmptyState(completedList, 'No completed tasks yet.');
                }

                // Load events
                events = data.events || {};
                console.log('Events loaded:', Object.keys(events).length, 'dates have events');

                isDataLoaded = true;
                renderCalendar();
                displayEventsForDate(selectedDateStr);

            } catch (error) {
                console.error('Error loading data:', error);

                // Clear loading indicators and show error
                ongoingList.innerHTML = '';
                completedList.innerHTML = '';
                eventList.innerHTML = '';

                showEmptyState(ongoingList, 'Error loading tasks. Please refresh the page.');
                showEmptyState(completedList, 'Error loading tasks. Please refresh the page.');
                showEmptyState(eventList, 'Error loading events. Please refresh the page.');

                showError('Failed to load data from server. Please check your connection and refresh the page.');
            }
        }

        async function sendData(action, payload) {
            try {
                console.log(`Sending ${action} to server:`, payload);
                const response = await fetch(servletUrl, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ action: action, ...payload })
                });

                if (!response.ok) {
                    throw new Error(`Server responded with status: ${response.status}`);
                }

                const result = await response.json();
                console.log(`Server response for ${action}:`, result);
                return result;
            } catch (error) {
                console.error(`Error performing action '${action}':`, error);
                showError(`Failed to ${action}. Please try again.`);
                return null;
            }
        }

        // --- TASK MANAGER FUNCTIONS ---
        // Modified function to accept full task object
        function createTaskElement(id, text, priority, completed = false) {
            const li = document.createElement("li");
            li.dataset.id = id;
            if (completed) li.classList.add('completed');

            const colorBar = document.createElement("div");
            colorBar.className = "task-color-bar";
            colorBar.style.backgroundColor = priorityColors[priority];

            const checkbox = document.createElement("input");
            checkbox.type = "checkbox";
            checkbox.checked = completed;

            const span = document.createElement("span");
            span.textContent = text;

            const deleteBtn = document.createElement("button");
            deleteBtn.innerHTML = "×";
            deleteBtn.className = "delete-btn";

            deleteBtn.addEventListener("click", async () => {
                li.remove(); // Optimistic delete
                const result = await sendData('deleteTask', { id: parseInt(li.dataset.id) });
                if (!result || result.status !== 'success') {
                    // If failed, refresh to get correct state
                    fetchData();
                }
            });

            checkbox.addEventListener("change", async () => {
                const isCompleted = checkbox.checked;

                // Store original state for rollback
                const originalCompleted = !isCompleted;
                const originalParent = li.parentNode;

                // Update UI optimistically
                if (isCompleted) {
                    li.classList.add('completed');
                    // Remove empty state message if it exists
                    const emptyState = completedList.querySelector('.empty-state');
                    if (emptyState) emptyState.remove();
                    completedList.appendChild(li);
                } else {
                    li.classList.remove('completed');
                    // Remove empty state message if it exists
                    const emptyState = ongoingList.querySelector('.empty-state');
                    if (emptyState) emptyState.remove();
                    ongoingList.appendChild(li);
                }

                // Send to server with proper integer ID
                const result = await sendData('updateTask', {
                    id: parseInt(li.dataset.id),
                    completed: isCompleted
                });

                if (!result || result.status !== 'success') {
                    // Rollback UI changes on failure
                    checkbox.checked = originalCompleted;
                    if (originalCompleted) {
                        li.classList.add('completed');
                    } else {
                        li.classList.remove('completed');
                    }
                    originalParent.appendChild(li);

                    // Show error message
                    showError('Failed to update task status. Please try again.');

                    // Refresh to get correct state
                    fetchData();
                }
            });

            li.appendChild(colorBar);
            li.appendChild(checkbox);
            li.appendChild(span);
            li.appendChild(deleteBtn);
            return li;
        }

        async function addTask() {
            const taskText = taskInput.value.trim();
            if (taskText !== "") {
                const selectedPriority = taskPrioritySelect.value;

                // Clear input immediately for better UX
                taskInput.value = '';

                // Send data to the server first
                const response = await sendData('addTask', { text: taskText, priority: selectedPriority });

                // On success, refresh all data from the server to get the real ID
                if (response && response.status === 'success' && response.id) {
                    fetchData();
                } else {
                    // On failure, restore the input value
                    taskInput.value = taskText;
                }
            }
        }

        // --- SCHEDULER FUNCTIONS ---
        function renderCalendar() {
            if (!isDataLoaded) return;

            const today = new Date();
            today.setHours(0, 0, 0, 0);
            const month = currentDate.getMonth();
            const year = currentDate.getFullYear();

            monthYearEl.textContent = currentDate.toLocaleDateString('en-US', { month: 'long', year: 'numeric' });
            calendarDaysEl.innerHTML = "";

            const firstDayOfMonth = new Date(year, month, 1).getDay();
            const daysInMonth = new Date(year, month + 1, 0).getDate();

            for (let i = 0; i < firstDayOfMonth; i++) {
                calendarDaysEl.appendChild(document.createElement("div"));
            }

            for (let i = 1; i <= daysInMonth; i++) {
                const dayCell = document.createElement("div");
                dayCell.className = "calendar-day";

                const dayDate = new Date(year, month, i);
                if (dayDate < today) {
                    dayCell.classList.add('past-day');
                }

                const dayNumber = document.createElement("span");
                dayNumber.className = "day-number";
                dayNumber.textContent = i;

                if (i === today.getDate() && month === today.getMonth() && year === today.getFullYear()) {
                    dayCell.classList.add("today");
                }

                const dateStr = year + '-' + String(month + 1).padStart(2, '0') + '-' + String(i).padStart(2, '0');
                dayCell.dataset.date = dateStr;

                if (dateStr === selectedDateStr) {
                    dayCell.classList.add('selected');
                }

                const eventsContainer = document.createElement("div");
                eventsContainer.className = "events-container";

                if (events[dateStr]) {
                    events[dateStr].forEach(event => {
                        const dot = document.createElement("div");
                        dot.className = "event-dot";
                        dot.style.backgroundColor = priorityColors[event.priority];
                        eventsContainer.appendChild(dot);
                    });
                }

                dayCell.appendChild(dayNumber);
                dayCell.appendChild(eventsContainer);

                dayCell.addEventListener('click', () => selectDay(dayCell, dateStr));
                dayCell.addEventListener('dblclick', () => openEventModal(dateStr));

                calendarDaysEl.appendChild(dayCell);
            }
        }

        function selectDay(dayCell, dateStr) {
            selectedDateStr = dateStr;

            const allDays = document.querySelectorAll('.calendar-day');
            allDays.forEach(d => d.classList.remove('selected'));
            dayCell.classList.add('selected');

            displayEventsForDate(dateStr);
        }

        function displayEventsForDate(dateStr) {
            if (!isDataLoaded) return;

            const dayEvents = events[dateStr] || [];
            const formattedDate = dateStr ? new Date(dateStr + 'T00:00:00').toLocaleDateString('en-US', { month: 'long', day: 'numeric' }) : 'Select a date';
            eventListHeader.textContent = 'Events for ' + formattedDate;
            eventList.innerHTML = '';

            if (dayEvents.length === 0) {
                noEventsMessage.style.display = 'block';
            } else {
                noEventsMessage.style.display = 'none';
                dayEvents.forEach(event => {
                    const li = document.createElement('li');
                    li.className = 'event-item';

                    const colorDiv = document.createElement('div');
                    colorDiv.className = 'event-item-color';
                    colorDiv.style.backgroundColor = priorityColors[event.priority];

                    const textSpan = document.createElement('span');
                    textSpan.textContent = event.text;

                    const deleteBtn = document.createElement("button");
                    deleteBtn.innerHTML = "×";
                    deleteBtn.className = "delete-btn";
                    deleteBtn.addEventListener('click', async () => {
                        li.remove(); // Optimistic delete
                        const result = await sendData('deleteEvent', { id: parseInt(event.id) });
                        // After deleting, refresh from the server to get the correct state
                        if (result && result.status === 'success') {
                            fetchData();
                        } else {
                            // If failed, refresh anyway to get correct state
                            fetchData();
                        }
                    });

                    li.appendChild(colorDiv);
                    li.appendChild(textSpan);
                    li.appendChild(deleteBtn);
                    eventList.appendChild(li);
                });
            }
        }

        function openEventModal(dateStr) {
            const dayDate = new Date(dateStr + 'T00:00:00');
            const today = new Date();
            today.setHours(0, 0, 0, 0);

            if (dayDate < today) {
                return;
            }

            const dayCell = document.querySelector('[data-date="' + dateStr + '"]');
            if (dayCell) selectDay(dayCell, dateStr);

            const formattedDate = dayDate.toLocaleDateString('en-US', { month: 'long', day: 'numeric' });
            modalTitle.textContent = 'Add Event for ' + formattedDate;
            eventInput.value = "";
            eventModal.classList.add("show");
        }

        function closeEventModal() {
            eventModal.classList.remove("show");
        }

        async function saveEvent() {
            const eventText = eventInput.value.trim();
            if (eventText && selectedDateStr) {
                // Clear modal input immediately
                eventInput.value = "";
                closeEventModal();

                // Optimistic UI Update
                if (!events[selectedDateStr]) {
                    events[selectedDateStr] = [];
                }
                const tempEvent = { text: eventText, priority: eventPriority.value, id: 'temp-' + Date.now() };
                events[selectedDateStr].push(tempEvent);

                renderCalendar();
                displayEventsForDate(selectedDateStr);

                // Send to server
                const response = await sendData('addEvent', {
                    date: selectedDateStr,
                    text: eventText,
                    priority: eventPriority.value
                });

                // Refresh from server to get correct state
                if (response && response.status === 'success') {
                    fetchData();
                } else {
                    // If it failed, refresh anyway to get correct state
                    fetchData();
                }
            }
        }

        // --- EVENT LISTENERS ---
        addTaskBtn.addEventListener("click", addTask);
        taskInput.addEventListener("keypress", (e) => {
            if (e.key === "Enter") addTask();
        });

        prevMonthBtn.addEventListener("click", () => {
            currentDate.setMonth(currentDate.getMonth() - 1);
            renderCalendar();
        });

        nextMonthBtn.addEventListener("click", () => {
            currentDate.setMonth(currentDate.getMonth() + 1);
            renderCalendar();
        });

        saveEventBtn.addEventListener("click", saveEvent);
        cancelEventBtn.addEventListener("click", closeEventModal);
        eventModal.addEventListener('click', (e) => {
            if (e.target === eventModal) closeEventModal();
        });

        // Add refresh button functionality (optional)
        function addRefreshButton() {
            const refreshBtn = document.createElement('button');
            refreshBtn.textContent = 'Refresh Data';
            refreshBtn.style.cssText = `
                position: fixed;
                top: 20px;
                right: 20px;
                background: #3d59a1;
                color: white;
                border: none;
                padding: 10px 15px;
                border-radius: 5px;
                cursor: pointer;
                z-index: 1000;
                font-size: 14px;
            `;
            refreshBtn.addEventListener('click', fetchData);
            document.body.appendChild(refreshBtn);
        }

        // --- INITIALIZATION ---
        function initializePage() {
            console.log('Initializing Task & Schedule Manager...');

            // Set today as selected date
            const today = new Date();
            selectedDateStr = today.getFullYear() + '-' +
                String(today.getMonth() + 1).padStart(2, '0') + '-' +
                String(today.getDate()).padStart(2, '0');

            console.log('Selected date set to:', selectedDateStr);

            // Initial render of calendar (will show loading state)
            renderCalendar();

            // Fetch data from server
            fetchData();

            // Add refresh button for debugging (optional)
            // addRefreshButton();
        }

        // Multiple initialization triggers to ensure data loads
        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', initializePage);
        } else {
            // DOM is already loaded
            initializePage();
        }

        // Also trigger on window load as a fallback
        window.addEventListener('load', () => {
            if (!isDataLoaded) {
                console.log('Window loaded, but data not yet loaded. Retrying...');
                fetchData();
            }
        });

        // Periodic refresh every 30 seconds (optional - uncomment if needed)
        /*
        setInterval(() => {
            if (isDataLoaded) {
                console.log('Periodic refresh of data...');
                fetchData();
            }
        }, 30000);
        */

    })();
</script>
