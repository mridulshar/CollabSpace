<%--
  File: AI.jsp
  Description: A fully functional, client-side AI chat interface using the Gemini API.
  This version includes Markdown rendering, a copy button, and persistent localStorage for chat history.
--%>
<%
    // Pass the username to the JavaScript code for user-specific storage.
    String usernameForJs = (String) session.getAttribute("username");
%>
<%-- Include the Showdown.js library to convert Markdown to HTML --%>
<script src="https://cdnjs.cloudflare.com/ajax/libs/showdown/2.1.0/showdown.min.js"></script>

<style>
    .ai-chat-wrapper {
        display: flex;
        flex-direction: column;
        height: 100%;
        width: 100%;
        box-sizing: border-box;
        background-color: #1a1b26; /* Matches dashboard background */
    }

    /* --- NEW: Chat History Controls --- */
    .chat-history-controls {
        padding: 10px 20px;
        background-color: #16161e;
        display: flex;
        align-items: center;
        gap: 15px;
        border-bottom: 1px solid #2a2a37;
    }
    .chat-history-controls label {
        font-weight: 500;
        color: #a9b1d6;
    }
    #chat-session-select {
        flex-grow: 1;
        padding: 8px 12px;
        background-color: #24283b;
        border: 1px solid #3b4261;
        border-radius: 8px;
        color: #c0caf5;
        font-size: 0.9rem;
    }
    #new-chat-btn {
        padding: 8px 15px;
        font-size: 0.9rem;
        font-weight: 600;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        background-color: #3d59a1;
        color: #ffffff;
        transition: background-color 0.2s ease;
    }
    #new-chat-btn:hover {
        background-color: #4b6bbf;
    }


    /* Message display area */
    .chat-messages {
        flex-grow: 1;
        padding: 20px;
        overflow-y: auto;
        display: flex;
        flex-direction: column;
        gap: 15px;
    }

    /* General message bubble style */
    .message-bubble {
        max-width: 75%;
        padding: 12px 18px;
        border-radius: 18px;
        line-height: 1.6;
        word-wrap: break-word;
        position: relative; /* Needed for positioning the copy button */
    }

    /* User's message bubbles */
    .user-message {
        background: linear-gradient(90deg, #3d59a1, #5675c9);
        color: #ffffff;
        align-self: flex-end; /* Aligns to the right */
        border-bottom-right-radius: 4px;
    }

    /* AI's message bubbles */
    .ai-message {
        background-color: #24283b;
        color: #c0caf5;
        align-self: flex-start; /* Aligns to the left */
        border-bottom-left-radius: 4px;
    }

    /* --- NEW: Copy Button Styles --- */
    .copy-btn {
        position: absolute;
        top: 8px;
        right: 8px;
        background: #2a2a37;
        border: none;
        border-radius: 50%;
        width: 32px;
        height: 32px;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        opacity: 0; /* Hidden by default */
        transition: opacity 0.2s ease, background-color 0.2s ease;
    }
    .ai-message:hover .copy-btn {
        opacity: 1; /* Show on hover */
    }
    .copy-btn:hover {
        background-color: #3d59a1;
    }
    .copy-btn svg {
        width: 16px;
        height: 16px;
        fill: #a9b1d6;
    }
    .copy-btn.copied svg {
        fill: #9ece6a; /* Green color for success */
    }


    /* --- Styles for rendered Markdown content inside AI messages --- */
    .ai-message h1, .ai-message h2, .ai-message h3 {
        color: #7aa2f7;
        margin-top: 10px;
        margin-bottom: 5px;
    }
    .ai-message p {
        margin-top: 0;
        margin-bottom: 10px;
    }
    .ai-message ul, .ai-message ol {
        padding-left: 25px;
        margin-bottom: 10px;
    }
    .ai-message li {
        margin-bottom: 5px;
    }
    .ai-message strong {
        color: #9ece6a; /* A different color to make bold text stand out */
        font-weight: 600;
    }
    .ai-message code {
        font-family: 'Courier New', Courier, monospace;
        background-color: #16161e;
        padding: 2px 5px;
        border-radius: 4px;
        font-size: 0.9rem;
    }
    .ai-message pre {
        background-color: #16161e;
        padding: 15px;
        border-radius: 8px;
        overflow-x: auto;
        white-space: pre-wrap;
    }
    .ai-message pre code {
        background-color: transparent;
        padding: 0;
    }

    /* Error message styling */
    .error-message {
        background-color: #412a32;
        color: #f7768e;
        align-self: flex-start;
        border-bottom-left-radius: 4px;
    }

    /* "Thinking" indicator for the AI */
    .thinking-indicator {
        align-self: flex-start;
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 12px 18px;
    }
    .thinking-indicator .dot {
        width: 8px;
        height: 8px;
        background-color: #787c99;
        border-radius: 50%;
        animation: bounce 1.4s infinite ease-in-out both;
    }
    .thinking-indicator .dot:nth-child(1) { animation-delay: -0.32s; }
    .thinking-indicator .dot:nth-child(2) { animation-delay: -0.16s; }
    @keyframes bounce {
        0%, 80%, 100% { transform: scale(0); }
        40% { transform: scale(1.0); }
    }


    /* Input form area */
    .chat-form-container {
        padding: 20px;
        border-top: 1px solid #2a2a37;
    }

    #chat-form {
        display: flex;
        gap: 15px;
    }

    #chat-input {
        flex-grow: 1;
        padding: 14px 20px;
        font-size: 1rem;
        background-color: #24283b;
        border: 1px solid #3b4261;
        border-radius: 50px;
        color: #c0caf5;
        transition: border-color 0.3s ease;
    }

    #chat-input:focus {
        outline: none;
        border-color: #7aa2f7;
    }

    #send-btn {
        width: 100px;
        font-size: 1rem;
        font-weight: 600;
        border: none;
        border-radius: 50px;
        cursor: pointer;
        background: linear-gradient(90deg, #3d59a1, #5675c9);
        color: #ffffff;
        transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    #send-btn:hover:not(:disabled) {
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(61, 89, 161, 0.3);
    }

    #send-btn:disabled {
        opacity: 0.6;
        cursor: not-allowed;
    }
</style>

<div class="ai-chat-wrapper">
    <div class="chat-history-controls">
        <label for="chat-session-select">Chat History:</label>
        <select id="chat-session-select"></select>
        <button id="new-chat-btn">New Chat</button>
    </div>
    <div class="chat-messages" id="chatMessages">
        <!-- Messages will be dynamically added here -->
    </div>
    <div class="chat-form-container">
        <form id="chat-form">
            <input type="text" id="chat-input" placeholder="Ask me anything..." autocomplete="off">
            <button type="submit" id="send-btn">Send</button>
        </form>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', () => {
        // --- DOM Element References ---
        const chatForm = document.getElementById('chat-form');
        const chatInput = document.getElementById('chat-input');
        const sendBtn = document.getElementById('send-btn');
        const chatMessages = document.getElementById('chatMessages');
        const sessionSelect = document.getElementById('chat-session-select');
        const newChatBtn = document.getElementById('new-chat-btn');

        // --- Get Username from JSP ---
        const loggedInUser = "<%= usernameForJs %>";
        const storageKey = 'studyAiChatSessions_' + loggedInUser;

        // --- Gemini API Configuration ---
        const apiKey = "AIzaSyCcVcyJtG8A-aL_WlnV1WBWlZMXk9La4o8";
        const apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-05-20:generateContent?key=' + apiKey;

        // --- Initialize Markdown Converter ---
        const converter = new showdown.Converter({
            simplifiedAutoLink: true,
            strikethrough: true,
            tables: true
        });

        // --- Chat History Management ---
        let allSessions = [];
        let currentSessionIndex = 0;

        /**
         * Saves all chat sessions to localStorage.
         */
        function saveSessions() {
            // Keep only the last 2 sessions
            if (allSessions.length > 2) {
                allSessions.shift(); // Remove the oldest session
            }
            localStorage.setItem(storageKey, JSON.stringify(allSessions));
        }

        /**
         * Loads sessions from localStorage and populates the UI.
         */
        function loadSessions() {
            const savedSessions = localStorage.getItem(storageKey);
            allSessions = savedSessions ? JSON.parse(savedSessions) : [];

            updateSessionDropdown();

            // Load the most recent chat (the last one in the array)
            currentSessionIndex = allSessions.length - 1;
            if (currentSessionIndex < 0) {
                startNewChat(); // Start a fresh chat if no history exists
            } else {
                loadChat(currentSessionIndex);
            }
        }

        /**
         * Updates the dropdown menu with the list of saved chats.
         */
        function updateSessionDropdown() {
            sessionSelect.innerHTML = '';
            if (allSessions.length === 0) {
                const option = new Option("New Chat", "0");
                sessionSelect.add(option);
            } else {
                allSessions.forEach((session, index) => {
                    // Give each chat a name based on the first user message
                    const firstUserMsg = session.find(m => m.role === 'user');
                    const chatName = firstUserMsg ? firstUserMsg.parts[0].text.substring(0, 30) + '...' : 'Chat ' + (index + 1);
                    const option = new Option(chatName, index);
                    sessionSelect.add(option);
                });
            }
            // Select the current chat in the dropdown
            sessionSelect.value = currentSessionIndex;
        }

        /**
         * Loads a specific chat session into the view.
         * @param {number} index - The index of the session to load from allSessions.
         */
        function loadChat(index) {
            currentSessionIndex = index;
            const chatHistory = allSessions[index] || [];
            chatMessages.innerHTML = ''; // Clear the display

            if (chatHistory.length === 0) {
                appendMessage("Hello! I'm your AI study assistant. How can I help you today?", 'ai', []);
            } else {
                chatHistory.forEach(message => {
                    appendMessage(message.parts[0].text, message.role === 'user' ? 'user' : 'ai', chatHistory);
                });
            }
            sessionSelect.value = currentSessionIndex;
        }

        /**
         * Starts a new, empty chat session.
         */
        function startNewChat() {
            allSessions.push([]); // Add a new empty array for the new session
            currentSessionIndex = allSessions.length - 1;
            loadChat(currentSessionIndex);
            updateSessionDropdown();
            saveSessions();
        }


        /**
         * Copies text to the clipboard and provides user feedback.
         */
        function copyToClipboard(text, button) {
            const textArea = document.createElement('textarea');
            textArea.value = text;
            document.body.appendChild(textArea);
            textArea.select();
            try {
                document.execCommand('copy');
                button.innerHTML = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/></svg>';
                button.classList.add('copied');
                setTimeout(() => {
                    button.innerHTML = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M16 1H4c-1.1 0-2 .9-2 2v14h2V3h12V1zm3 4H8c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h11c1.1 0 2-.9 2-2V7c0-1.1-.9-2-2-2zm0 16H8V7h11v14z"/></svg>';
                    button.classList.remove('copied');
                }, 2000);
            } catch (err) {
                console.error('Failed to copy text: ', err);
            }
            document.body.removeChild(textArea);
        }

        /**
         * Appends a message to the chat window.
         */
        function appendMessage(text, type, currentHistory) {
            const messageBubble = document.createElement('div');
            messageBubble.classList.add('message-bubble', type + '-message');

            if (type === 'ai') {
                const htmlContent = converter.makeHtml(text);
                messageBubble.innerHTML = htmlContent;

                const copyBtn = document.createElement('button');
                copyBtn.className = 'copy-btn';
                copyBtn.title = 'Copy text';
                copyBtn.innerHTML = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M16 1H4c-1.1 0-2 .9-2 2v14h2V3h12V1zm3 4H8c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h11c1.1 0 2-.9 2-2V7c0-1.1-.9-2-2-2zm0 16H8V7h11v14z"/></svg>';
                copyBtn.addEventListener('click', () => copyToClipboard(text, copyBtn));
                messageBubble.appendChild(copyBtn);

            } else {
                messageBubble.textContent = text;
            }

            chatMessages.appendChild(messageBubble);
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        /**
         * Shows or hides the "thinking..." indicator.
         */
        function showThinkingIndicator(show) {
            let indicator = document.getElementById('thinking-indicator');
            if (show) {
                if (!indicator) {
                    indicator = document.createElement('div');
                    indicator.id = 'thinking-indicator';
                    indicator.className = 'message-bubble thinking-indicator';
                    indicator.innerHTML = '<div class="dot"></div><div class="dot"></div><div class="dot"></div>';
                    chatMessages.appendChild(indicator);
                    chatMessages.scrollTop = chatMessages.scrollHeight;
                }
            } else {
                if (indicator) indicator.remove();
            }
        }

        /**
         * Handles the form submission to send a prompt to the AI.
         */
        async function handleChatSubmit(event) {
            event.preventDefault();
            const userPrompt = chatInput.value.trim();

            if (!userPrompt) return;

            // Get the current chat history for this session
            let currentHistory = allSessions[currentSessionIndex];

            appendMessage(userPrompt, 'user', currentHistory);
            currentHistory.push({ role: "user", parts: [{ text: userPrompt }] });
            saveSessions();
            updateSessionDropdown(); // Update dropdown in case it's the first message
            chatInput.value = '';

            if (apiKey === "PASTE_YOUR_API_KEY_HERE") {
                appendMessage("API Key not set. Please add your Gemini API key to the AI.jsp file.", 'error', currentHistory);
                return;
            }

            sendBtn.disabled = true;
            showThinkingIndicator(true);

            try {
                const payload = { contents: currentHistory }; // Send only the current chat's history
                const response = await fetch(apiUrl, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(payload)
                });

                if (!response.ok) throw new Error('API request failed with status: ' + response.status);

                const result = await response.json();

                if (result.candidates && result.candidates.length > 0 && result.candidates[0].content && result.candidates[0].content.parts) {
                    const aiResponse = result.candidates[0].content.parts[0].text;
                    currentHistory.push({ role: "model", parts: [{ text: aiResponse }] });
                    appendMessage(aiResponse, 'ai', currentHistory);
                } else {
                    let errorMessage = "The AI returned an empty or blocked response.";
                    if (result.promptFeedback && result.promptFeedback.blockReason) {
                        errorMessage = "My response was blocked. Reason: " + result.promptFeedback.blockReason;
                    }
                    appendMessage(errorMessage, 'error', currentHistory);
                    currentHistory.pop(); // Remove the user prompt that caused the error
                }

            } catch (error) {
                console.error("Error calling Gemini API:", error);
                appendMessage("Sorry, an error occurred. Please check the console for details.", 'error', currentHistory);
                currentHistory.pop();
            } finally {
                saveSessions();
                showThinkingIndicator(false);
                sendBtn.disabled = false;
                chatInput.focus();
            }
        }

        // --- Event Listeners ---
        chatForm.addEventListener('submit', handleChatSubmit);
        newChatBtn.addEventListener('click', startNewChat);
        sessionSelect.addEventListener('change', (e) => {
            loadChat(parseInt(e.target.value));
        });

        // --- Initial Setup ---
        loadSessions();
    });
</script>
