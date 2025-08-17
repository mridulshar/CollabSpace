<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz Dashboard - AI Generated Quiz</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Helvetica Neue', Arial, sans-serif;
            background: linear-gradient(135deg, #0f0f23 0%, #1a1a2e 50%, #16213e 100%);
            color: #a9b1d6;
            min-height: 100vh;
            overflow-x: hidden;
        }

        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 1rem;
            min-height: 100vh;
        }

        /* Header Styles */
        .quiz-header {
            background: rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(102, 126, 234, 0.2);
            border-radius: 1rem;
            padding: 1.5rem;
            margin-bottom: 2rem;
            backdrop-filter: blur(20px);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .quiz-title {
            font-size: 1.8rem;
            font-weight: 700;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .quiz-stats {
            display: flex;
            gap: 2rem;
            align-items: center;
            flex-wrap: wrap;
        }

        .stat-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 1rem;
            background: rgba(102, 126, 234, 0.1);
            border-radius: 0.5rem;
            font-weight: 500;
        }

        .stat-icon {
            color: #667eea;
        }

        /* Timer Styles */
        .timer-container {
            background: rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(102, 126, 234, 0.2);
            border-radius: 1rem;
            padding: 1.5rem;
            margin-bottom: 2rem;
            text-align: center;
            backdrop-filter: blur(20px);
        }

        .timer-display {
            font-size: 3rem;
            font-weight: 700;
            color: #4facfe;
            margin-bottom: 0.5rem;
            font-family: 'Courier New', monospace;
        }

        .timer-display.warning {
            color: #f59e0b;
            animation: pulse 1s infinite;
        }

        .timer-display.danger {
            color: #ef4444;
            animation: pulse 0.5s infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.7; }
        }

        .timer-label {
            font-size: 1rem;
            color: rgba(255, 255, 255, 0.7);
        }

        /* Question Container Styles */
        .question-container {
            background: rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(102, 126, 234, 0.2);
            border-radius: 1rem;
            padding: 2rem;
            margin-bottom: 2rem;
            backdrop-filter: blur(20px);
            animation: slideIn 0.5s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .question-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid rgba(102, 126, 234, 0.2);
        }

        .question-number {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            font-weight: 600;
        }

        .difficulty-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 1rem;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .difficulty-easy { background: rgba(34, 197, 94, 0.2); color: #22c55e; }
        .difficulty-medium { background: rgba(249, 115, 22, 0.2); color: #f97316; }
        .difficulty-hard { background: rgba(239, 68, 68, 0.2); color: #ef4444; }

        .question-text {
            font-size: 1.3rem;
            font-weight: 600;
            line-height: 1.6;
            margin-bottom: 2rem;
            color: #ffffff;
        }

        /* Options Styles */
        .options-container {
            display: grid;
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .option {
            background: rgba(0, 0, 0, 0.2);
            border: 2px solid rgba(102, 126, 234, 0.3);
            border-radius: 0.75rem;
            padding: 1.25rem;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .option:hover {
            border-color: rgba(102, 126, 234, 0.6);
            background: rgba(102, 126, 234, 0.1);
            transform: translateY(-2px);
        }

        .option.selected {
            border-color: #667eea;
            background: rgba(102, 126, 234, 0.2);
        }

        .option.correct {
            border-color: #22c55e;
            background: rgba(34, 197, 94, 0.2);
        }

        .option.incorrect {
            border-color: #ef4444;
            background: rgba(239, 68, 68, 0.2);
        }

        .option-letter {
            width: 2.5rem;
            height: 2.5rem;
            border-radius: 50%;
            background: rgba(102, 126, 234, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            color: #ffffff;
        }

        .option.selected .option-letter {
            background: #667eea;
        }

        .option.correct .option-letter {
            background: #22c55e;
        }

        .option.incorrect .option-letter {
            background: #ef4444;
        }

        .option-text {
            flex: 1;
            font-size: 1.1rem;
            font-weight: 500;
        }

        /* Control Buttons */
        .controls-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .btn {
            padding: 0.875rem 1.5rem;
            border: none;
            border-radius: 0.5rem;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            text-decoration: none;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.5s ease;
        }

        .btn:hover::before {
            left: 100%;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #ffffff;
        }

        .btn-secondary {
            background: rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(102, 126, 234, 0.3);
            color: #a9b1d6;
        }

        .btn-success {
            background: linear-gradient(135deg, #22c55e 0%, #16a34a 100%);
            color: #ffffff;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        }

        .btn:disabled {
            background: rgba(42, 42, 55, 0.6);
            color: rgba(169, 177, 214, 0.5);
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        /* Progress Bar */
        .progress-container {
            background: rgba(0, 0, 0, 0.3);
            border-radius: 0.5rem;
            height: 0.5rem;
            margin: 1rem 0;
            overflow: hidden;
        }

        .progress-bar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            height: 100%;
            transition: width 0.3s ease;
            border-radius: 0.5rem;
        }

        /* Results Modal */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.8);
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
            background: rgba(0, 0, 0, 0.9);
            border: 1px solid rgba(102, 126, 234, 0.3);
            border-radius: 1rem;
            padding: 2rem;
            max-width: 500px;
            width: 90%;
            text-align: center;
            backdrop-filter: blur(20px);
            transform: scale(0.8);
            transition: transform 0.3s ease;
        }

        .modal-overlay.show .modal-content {
            transform: scale(1);
        }

        .results-score {
            font-size: 4rem;
            font-weight: 700;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 1rem;
        }

        .results-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
            gap: 1rem;
            margin: 2rem 0;
        }

        .result-item {
            background: rgba(102, 126, 234, 0.1);
            border-radius: 0.5rem;
            padding: 1rem;
        }

        .result-value {
            font-size: 1.5rem;
            font-weight: 700;
            color: #ffffff;
        }

        .result-label {
            font-size: 0.9rem;
            color: rgba(255, 255, 255, 0.7);
            margin-top: 0.25rem;
        }

        /* Loading States */
        .loading-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 60vh;
            text-align: center;
        }

        .loading-spinner {
            width: 4rem;
            height: 4rem;
            border: 4px solid rgba(102, 126, 234, 0.3);
            border-top: 4px solid #667eea;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin-bottom: 1rem;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .dashboard-container {
                padding: 0.5rem;
            }

            .quiz-header {
                flex-direction: column;
                text-align: center;
            }

            .quiz-stats {
                justify-content: center;
            }

            .timer-display {
                font-size: 2rem;
            }

            .question-text {
                font-size: 1.1rem;
            }

            .controls-container {
                justify-content: center;
            }
        }
    </style>
</head>
<body>
<div class="dashboard-container">
    <!-- Quiz Header -->
    <div class="quiz-header">
        <div class="quiz-title">
            <i class="fas fa-brain"></i> AI Generated Quiz
        </div>
        <div class="quiz-stats">
            <div class="stat-item">
                <i class="fas fa-question-circle stat-icon"></i>
                <span id="totalQuestions">...</span> Questions
            </div>
            <div class="stat-item">
                <i class="fas fa-chart-bar stat-icon"></i>
                <span id="difficulty">...</span>
            </div>
            <div class="stat-item">
                <i class="fas fa-clock stat-icon"></i>
                <span id="timePerQuestion">...</span>s per question
            </div>
        </div>
    </div>

    <!-- Timer -->
    <div class="timer-container">
        <div class="timer-display" id="timer">--:--</div>
        <div class="timer-label">Time Remaining</div>
    </div>

    <!-- Progress Bar -->
    <div class="progress-container">
        <div class="progress-bar" id="progressBar" style="width: 0%"></div>
    </div>

    <!-- Loading State -->
    <div class="loading-container" id="loadingContainer">
        <div class="loading-spinner"></div>
        <h2>Loading your personalized quiz...</h2>
    </div>

    <!-- Question Container -->
    <div class="question-container" id="questionContainer" style="display: none;">
        <div class="question-header">
            <div class="question-number" id="questionNumber">Question ... of ...</div>
            <div class="difficulty-badge" id="questionDifficulty">...</div>
        </div>

        <div class="question-text" id="questionText">
            Loading question...
        </div>

        <div class="options-container" id="optionsContainer">
            <!-- Options will be populated by JavaScript -->
        </div>

        <div class="controls-container">
            <button class="btn btn-secondary" id="prevBtn" onclick="previousQuestion()" disabled>
                <i class="fas fa-chevron-left"></i> Previous
            </button>

            <button class="btn btn-primary" id="nextBtn" onclick="nextQuestion()" disabled>
                Next <i class="fas fa-chevron-right"></i>
            </button>

            <button class="btn btn-success" id="finishBtn" onclick="finishQuiz()" style="display: none;">
                <i class="fas fa-flag-checkered"></i> Finish Quiz
            </button>
        </div>
    </div>
</div>

<!-- Results Modal -->
<div class="modal-overlay" id="resultsModal">
    <div class="modal-content">
        <h2>🎉 Quiz Complete!</h2>
        <div class="results-score" id="finalScore">--%</div>

        <div class="results-details">
            <div class="result-item">
                <div class="result-value" id="correctCount">--</div>
                <div class="result-label">Correct</div>
            </div>
            <div class="result-item">
                <div class="result-value" id="incorrectCount">--</div>
                <div class="result-label">Incorrect</div>
            </div>
            <div class="result-item">
                <div class="result-value" id="totalTime">--:--</div>
                <div class="result-label">Total Time</div>
            </div>
            <div class="result-item">
                <div class="result-value" id="accuracy">--%</div>
                <div class="result-label">Accuracy</div>
            </div>
        </div>

        <div style="display: flex; gap: 1rem; justify-content: center; margin-top: 2rem; flex-wrap: wrap;">
            <button class="btn btn-success" onclick="downloadQuizPDF()">
                <i class="fas fa-file-pdf"></i> Download PDF Report
            </button>
            <button class="btn btn-primary" onclick="retakeQuiz()">
                <i class="fas fa-redo"></i> Retake Quiz
            </button>
            <button class="btn btn-secondary" onclick="closeQuiz()">
                <i class="fas fa-times"></i> Close
            </button>
        </div>
    </div>
</div>

<script>
    // Quiz state variables
    let quizData = null;
    let currentQuestion = 0;
    let userAnswers = [];
    let timeRemaining = 60;
    let timerInterval = null;
    let quizStartTime = null;
    let totalQuizTime = 0;

    // Show error message
    function showError(message) {
        const loadingContainer = document.getElementById('loadingContainer');
        loadingContainer.innerHTML = '<div style="text-align: center; color: #ef4444;">' +
            '<i class="fas fa-exclamation-triangle" style="font-size: 3rem; margin-bottom: 1rem;"></i>' +
            '<h2>Error Loading Quiz</h2>' +
            '<p>' + message + '</p>' +
            '<button class="btn btn-primary" onclick="window.close()" style="margin-top: 1rem;">' +
            '<i class="fas fa-times"></i> Close Window' +
            '</button>' +
            '</div>';
    }

    // Initialize the quiz
    function initializeQuiz() {
        // ONLY try to load quiz data from sessionStorage.
        const storedData = sessionStorage.getItem('currentQuizData');

        if (storedData) {
            try {
                quizData = JSON.parse(storedData);
                console.log('Quiz data loaded successfully from sessionStorage:', quizData);
            } catch (e) {
                console.error('Error parsing quiz data from sessionStorage:', e);
                showError('Failed to parse quiz data. It might be corrupted. Please try generating a new quiz.');
                return;
            }
        } else {
            // If no data is found in sessionStorage, show an error immediately.
            console.error('No quiz data found in sessionStorage.');
            showError('Could not find quiz data. Please return to the main page and generate a new quiz.');
            return;
        }

        // Validate the structure of the loaded quiz data
        if (!quizData || !quizData.questions || !Array.isArray(quizData.questions) || quizData.questions.length === 0 || !quizData.config) {
            console.error('Invalid quiz data structure:', quizData);
            showError('The received quiz data has an invalid format. Please try again.');
            return;
        }

        // --- If we reach here, the data is valid ---

        // Update the quiz header with the config details
        document.getElementById('totalQuestions').textContent = quizData.config.totalQuestions;
        document.getElementById('difficulty').textContent = capitalizeFirst(quizData.config.difficulty);
        document.getElementById('timePerQuestion').textContent = quizData.config.timePerQuestion;

        // Set the time for the first question
        timeRemaining = quizData.config.timePerQuestion;

        // Hide the loading spinner and show the quiz container
        document.getElementById('loadingContainer').style.display = 'none';
        document.getElementById('questionContainer').style.display = 'block';

        // Start the quiz
        startQuiz();
    }

    // Start the quiz
    function startQuiz() {
        quizStartTime = Date.now();
        userAnswers = new Array(quizData.questions.length).fill(null);
        loadQuestion(0);
        startTimer();
    }

    // Load a specific question
    function loadQuestion(index) {
        if (index >= quizData.questions.length) {
            finishQuiz();
            return;
        }

        const question = quizData.questions[index];
        currentQuestion = index;

        // Update question number and progress
        document.getElementById('questionNumber').textContent = 'Question ' + (index + 1) + ' of ' + quizData.questions.length;
        document.getElementById('questionDifficulty').textContent = capitalizeFirst(question.difficulty);
        document.getElementById('questionDifficulty').className = 'difficulty-badge difficulty-' + question.difficulty;

        // Update progress bar
        const progress = ((index + 1) / quizData.questions.length) * 100;
        document.getElementById('progressBar').style.width = progress + '%';

        // Load question text
        document.getElementById('questionText').textContent = question.question;

        // Load options
        const optionsContainer = document.getElementById('optionsContainer');
        optionsContainer.innerHTML = '';

        question.options.forEach((option, optionIndex) => {
            const optionElement = document.createElement('div');
            optionElement.className = 'option';
            optionElement.onclick = () => selectOption(optionIndex);

            const isSelected = userAnswers[index] === optionIndex;
            if (isSelected) {
                optionElement.classList.add('selected');
            }

            optionElement.innerHTML = '<div class="option-letter">' + String.fromCharCode(65 + optionIndex) + '</div>' +
                '<div class="option-text">' + option + '</div>';

            optionsContainer.appendChild(optionElement);
        });

        // Update navigation buttons
        updateNavigationButtons();

        // Reset timer for new question
        resetTimer();
    }

    // Select an option
    function selectOption(optionIndex) {
        document.querySelectorAll('.option').forEach(option => {
            option.classList.remove('selected');
        });
        document.querySelectorAll('.option')[optionIndex].classList.add('selected');
        userAnswers[currentQuestion] = optionIndex;
        document.getElementById('nextBtn').disabled = false;

        if (currentQuestion === quizData.questions.length - 1) {
            document.getElementById('finishBtn').style.display = 'inline-flex';
        }
    }

    // Navigation functions
    function nextQuestion() {
        if (currentQuestion < quizData.questions.length - 1) {
            loadQuestion(currentQuestion + 1);
        }
    }

    function previousQuestion() {
        if (currentQuestion > 0) {
            loadQuestion(currentQuestion - 1);
        }
    }

    function updateNavigationButtons() {
        document.getElementById('prevBtn').disabled = currentQuestion === 0;
        document.getElementById('nextBtn').disabled = userAnswers[currentQuestion] === null;

        if (currentQuestion === quizData.questions.length - 1) {
            document.getElementById('nextBtn').style.display = 'none';
            if (userAnswers[currentQuestion] !== null) {
                document.getElementById('finishBtn').style.display = 'inline-flex';
            }
        } else {
            document.getElementById('nextBtn').style.display = 'inline-flex';
            document.getElementById('finishBtn').style.display = 'none';
        }
    }

    // Timer functions
    function startTimer() {
        timerInterval = setInterval(() => {
            timeRemaining--;
            updateTimerDisplay();

            if (timeRemaining <= 0) {
                if (currentQuestion < quizData.questions.length - 1) {
                    nextQuestion();
                } else {
                    finishQuiz();
                }
            }
        }, 1000);
    }

    function resetTimer() {
        clearInterval(timerInterval);
        timeRemaining = quizData.config.timePerQuestion;
        updateTimerDisplay();
        startTimer();
    }

    function updateTimerDisplay() {
        const minutes = Math.floor(timeRemaining / 60);
        const seconds = timeRemaining % 60;
        const display = minutes.toString().padStart(2, '0') + ':' + seconds.toString().padStart(2, '0');
        const timerElement = document.getElementById('timer');
        timerElement.textContent = display;

        timerElement.classList.remove('warning', 'danger');
        if (timeRemaining <= 10) {
            timerElement.classList.add('danger');
        } else if (timeRemaining <= 30) {
            timerElement.classList.add('warning');
        }
    }

    // Finish quiz and show results
    function finishQuiz() {
        clearInterval(timerInterval);
        totalQuizTime = Date.now() - quizStartTime;
        const results = calculateResults();
        showResults(results);
    }

    // Calculate quiz results
    function calculateResults() {
        let correct = 0;
        quizData.questions.forEach((question, index) => {
            if (userAnswers[index] === question.correctAnswer) {
                correct++;
            }
        });
        const incorrect = quizData.questions.length - correct;
        const accuracy = Math.round((correct / quizData.questions.length) * 100);
        const totalTimeFormatted = formatTime(totalQuizTime);
        return { correct, incorrect, accuracy, totalTime: totalTimeFormatted };
    }

    // Show results modal
    function showResults(results) {
        document.getElementById('finalScore').textContent = results.accuracy + '%';
        document.getElementById('correctCount').textContent = results.correct;
        document.getElementById('incorrectCount').textContent = results.incorrect;
        document.getElementById('totalTime').textContent = results.totalTime;
        document.getElementById('accuracy').textContent = results.accuracy + '%';
        document.getElementById('resultsModal').classList.add('show');
    }

    // Modal functions
    function retakeQuiz() {
        sessionStorage.removeItem('currentQuizData');
        if (window.opener) {
            window.opener.location.reload();
        }
        window.close();
    }

    function closeQuiz() {
        sessionStorage.removeItem('currentQuizData');
        window.close();
    }

    // Utility functions
    function capitalizeFirst(str) {
        if (!str) return '';
        return str.charAt(0).toUpperCase() + str.slice(1);
    }

    // Initialize quiz when page loads
    document.addEventListener('DOMContentLoaded', function() {
        initializeQuiz();
    });

    // PDF Download functionality
    function downloadQuizPDF() {
        const results = calculateResults();
        const docContent = generatePDFContent(results);
        const element = document.createElement('a');
        const file = new Blob([docContent], { type: 'text/html' });
        element.href = URL.createObjectURL(file);
        element.download = 'Quiz_Report_' + new Date().toISOString().split('T')[0] + '.html';
        document.body.appendChild(element);
        element.click();
        document.body.removeChild(element);
    }

    function generatePDFContent(results) {
        const currentDate = new Date().toLocaleDateString();
        const currentTime = new Date().toLocaleTimeString();
        let questionsHTML = '';

        quizData.questions.forEach((question, index) => {
            const userAnswer = userAnswers[index];
            const isCorrect = userAnswer === question.correctAnswer;
            const userAnswerText = userAnswer !== null ? question.options[userAnswer] : 'Not answered';
            const correctAnswerText = question.options[question.correctAnswer];
            let optionsHTML = '';

            question.options.forEach((option, optIndex) => {
                let style = '';
                let correctAnswerTag = '';
                let userAnswerTag = '';

                if (optIndex === question.correctAnswer) {
                    style = 'background-color: #dcfce7; border-left: 4px solid #16a34a;';
                    correctAnswerTag = ' <strong style="color: #16a34a;">(Correct Answer)</strong>';
                } else if (optIndex === userAnswer) {
                    style = 'background-color: #fee2e2; border-left: 4px solid #dc2626;';
                }

                if (optIndex === userAnswer) {
                    if (isCorrect) {
                        userAnswerTag = ' <strong style="color: #16a34a;">(Your Answer)</strong>';
                    } else {
                        userAnswerTag = ' <strong style="color: #dc2626;">(Your Answer)</strong>';
                    }
                }

                optionsHTML += '<div style="margin-bottom: 8px; padding: 8px; border-radius: 4px; ' + style + '">' +
                    '<strong>' + String.fromCharCode(65 + optIndex) + '.</strong> ' + option +
                    correctAnswerTag + userAnswerTag + '</div>';
            });

            const questionResultStyle = isCorrect ? 'background-color: #f0f9ff;' : 'background-color: #fff7ed;';
            const resultColor = isCorrect ? '#16a34a' : '#dc2626';
            const resultText = isCorrect ? '✓ Correct' : '✗ Incorrect';
            let explanationHTML = '';

            if (question.explanation) {
                explanationHTML = '<div style="background-color: #f8fafc; padding: 15px; border-radius: 6px; border-left: 4px solid #3b82f6;">' +
                    '<h4 style="color: #3b82f6; margin-bottom: 8px;">Explanation:</h4>' +
                    '<p style="color: #334155; margin: 0;">' + question.explanation + '</p>' + '</div>';
            }

            questionsHTML += '<div style="margin-bottom: 30px; padding: 20px; border: 1px solid #ddd; border-radius: 8px; ' + questionResultStyle + '">' +
                '<h3 style="color: #333; margin-bottom: 15px;">Question ' + (index + 1) + '</h3>' +
                '<p style="font-size: 16px; color: #333; margin-bottom: 15px;"><strong>' + question.question + '</strong></p>' +
                '<div style="margin-bottom: 15px;"><h4 style="color: #666; margin-bottom: 10px;">Options:</h4>' + optionsHTML + '</div>' +
                '<div style="margin-bottom: 15px;">' +
                '<p><strong>Your Answer:</strong> <span style="color: ' + resultColor + ';">' + userAnswerText + '</span></p>' +
                '<p><strong>Correct Answer:</strong> <span style="color: #16a34a;">' + correctAnswerText + '</span></p>' +
                '<p><strong>Result:</strong> <span style="color: ' + resultColor + '; font-weight: bold;">' + resultText + '</span></p>' +
                '</div>' + explanationHTML + '</div>';
        });

        return '<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">' +
            '<title>Quiz Report - ' + currentDate + '</title><style>' +
            'body { font-family: Arial, sans-serif; margin: 40px; line-height: 1.6; color: #333; }' +
            '.header { text-align: center; margin-bottom: 40px; padding-bottom: 20px; border-bottom: 2px solid #3b82f6; }' +
            '.summary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; border-radius: 12px; margin-bottom: 40px; }' +
            '.summary-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-top: 20px; }' +
            '.summary-item { background: rgba(255,255,255,0.2); padding: 20px; border-radius: 8px; text-align: center; }' +
            '.summary-value { font-size: 2rem; font-weight: bold; display: block; }' +
            '.summary-label { font-size: 0.9rem; opacity: 0.9; }' +
            '.questions-section { margin-top: 40px; } @media print { body { margin: 20px; } }' +
            '</style></head><body>' +
            '<div class="header"><h1>🎯 AI Quiz Report</h1><p>Generated on ' + currentDate + ' at ' + currentTime + '</p></div>' +
            '<div class="summary"><h2 style="margin-top: 0; text-align: center;">Quiz Results Summary</h2>' +
            '<div class="summary-grid">' +
            '<div class="summary-item"><span class="summary-value">' + results.accuracy + '%</span><span class="summary-label">Final Score</span></div>' +
            '<div class="summary-item"><span class="summary-value">' + results.correct + '</span><span class="summary-label">Correct Answers</span></div>' +
            '<div class="summary-item"><span class="summary-value">' + results.incorrect + '</span><span class="summary-label">Incorrect Answers</span></div>' +
            '<div class="summary-item"><span class="summary-value">' + quizData.questions.length + '</span><span class="summary-label">Total Questions</span></div>' +
            '<div class="summary-item"><span class="summary-value">' + results.totalTime + '</span><span class="summary-label">Total Time</span></div>' +
            '<div class="summary-item"><span class="summary-value">' + capitalizeFirst(quizData.config?.difficulty || 'Medium') + '</span><span class="summary-label">Difficulty Level</span></div>' +
            '</div></div>' +
            '<div class="questions-section"><h2>📝 Detailed Question Review</h2>' + questionsHTML + '</div>' +
            '<div style="margin-top: 50px; padding-top: 30px; border-top: 2px solid #e5e7eb; text-align: center; color: #6b7280;">' +
            '<p>This report was generated by AI Quiz Generator</p><p>Keep practicing and improving your knowledge! 🚀</p>' +
            '</div></body></html>';
    }

    function formatTime(milliseconds) {
        const totalSeconds = Math.floor(milliseconds / 1000);
        const minutes = Math.floor(totalSeconds / 60);
        const seconds = totalSeconds % 60;
        return minutes.toString().padStart(2, '0') + ':' + seconds.toString().padStart(2, '0');
    }

    // Keyboard navigation
    document.addEventListener('keydown', function(e) {
        if (!quizData || document.getElementById('resultsModal').classList.contains('show')) return;
        if (e.key === 'ArrowLeft' && currentQuestion > 0) previousQuestion();
        else if (e.key === 'ArrowRight' && currentQuestion < quizData.questions.length - 1 && userAnswers[currentQuestion] !== null) nextQuestion();
        else if (e.key >= '1' && e.key <= '4') {
            const optionIndex = parseInt(e.key) - 1;
            if (quizData.questions[currentQuestion] && optionIndex < quizData.questions[currentQuestion].options.length) {
                selectOption(optionIndex);
            }
        }
    });

    // Prevent page refresh during quiz
    window.addEventListener('beforeunload', function(e) {
        if (quizStartTime && !document.getElementById('resultsModal').classList.contains('show')) {
            e.preventDefault();
            e.returnValue = '';
        }
    });
</script>
</body>
</html>
