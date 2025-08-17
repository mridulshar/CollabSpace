<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>

<style>
    .quiz-main-container {
        padding: 2rem;
        background: linear-gradient(135deg, #0f0f23 0%, #1a1a2e 50%, #16213e 100%);
        color: #a9b1d6;
        min-height: 100%;
        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Helvetica Neue', Arial, sans-serif;
        border-radius: 1rem;
        margin: 1rem;
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
    }

    .quiz-header {
        margin-bottom: 2rem;
        text-align: center;
    }

    .quiz-header h1 {
        font-size: 2.8rem;
        font-weight: 800;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin-bottom: 1rem;
        text-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
    }

    .quiz-header p {
        font-size: 1.1rem;
        color: rgba(255, 255, 255, 0.7);
        max-width: 600px;
        margin: 0 auto;
        line-height: 1.6;
    }

    .quiz-content {
        max-width: 800px;
        margin: 0 auto;
        display: grid;
        gap: 2rem;
    }

    .quiz-section {
        background: rgba(0, 0, 0, 0.3);
        border: 1px solid rgba(102, 126, 234, 0.2);
        border-radius: 1rem;
        padding: 1.5rem;
        backdrop-filter: blur(20px);
        transition: all 0.3s ease;
    }

    .quiz-section:hover {
        border-color: rgba(102, 126, 234, 0.4);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        transform: translateY(-2px);
    }

    .section-title {
        display: flex;
        align-items: center;
        gap: 0.75rem;
        margin-bottom: 1.5rem;
        font-size: 1.25rem;
        font-weight: 600;
        color: #ffffff;
    }

    .section-icon {
        width: 2.5rem;
        height: 2.5rem;
        border-radius: 0.75rem;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.1rem;
        color: #ffffff;
    }

    .upload-icon {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    }

    .config-icon {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    }

    /* Enhanced File Upload Styles */
    .file-upload-container {
        position: relative;
    }

    .file-upload-area {
        border: 2px dashed rgba(102, 126, 234, 0.3);
        border-radius: 0.75rem;
        padding: 1.5rem;
        text-align: center;
        transition: all 0.4s ease;
        cursor: pointer;
        background: rgba(0, 0, 0, 0.2);
        position: relative;
        overflow: hidden;
        min-height: 120px;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
    }

    .file-upload-area::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(102, 126, 234, 0.2), transparent);
        transition: left 0.6s ease;
    }

    .file-upload-area:hover::before {
        left: 100%;
    }

    .file-upload-area:hover {
        border-color: rgba(102, 126, 234, 0.6);
        background: rgba(102, 126, 234, 0.1);
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
    }

    .file-upload-area.dragover {
        border-color: #667eea;
        background: rgba(102, 126, 234, 0.2);
        transform: scale(1.01);
    }

    .upload-icon-large {
        font-size: 2.5rem;
        margin-bottom: 0.75rem;
        color: rgba(102, 126, 234, 0.7);
        transition: all 0.4s ease;
    }

    .file-upload-area:hover .upload-icon-large {
        color: #667eea;
        transform: scale(1.05);
    }

    .upload-text {
        font-size: 1.1rem;
        color: rgba(255, 255, 255, 0.8);
        margin-bottom: 0.25rem;
        font-weight: 500;
    }

    .upload-subtext {
        font-size: 0.9rem;
        color: rgba(255, 255, 255, 0.5);
    }

    .file-name-display {
        margin-top: 1rem;
        padding: 0.75rem 1rem;
        background: rgba(102, 126, 234, 0.2);
        border: 1px solid rgba(102, 126, 234, 0.3);
        border-radius: 0.5rem;
        color: #667eea;
        font-weight: 500;
        display: none;
        align-items: center;
        gap: 0.5rem;
    }

    /* Enhanced Form Controls */
    .form-group {
        margin-bottom: 1.5rem;
    }

    .form-label {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        font-weight: 600;
        margin-bottom: 0.75rem;
        color: #ffffff;
        font-size: 1rem;
    }

    .form-control {
        width: 100%;
        padding: 0.875rem 1rem;
        background: rgba(0, 0, 0, 0.3);
        border: 1px solid rgba(102, 126, 234, 0.3);
        border-radius: 0.5rem;
        color: #ffffff;
        font-size: 1rem;
        font-weight: 500;
        transition: all 0.3s ease;
    }

    .form-control:focus {
        outline: none;
        border-color: #667eea;
        background: rgba(0, 0, 0, 0.4);
        box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.2);
    }

    .form-control:disabled {
        opacity: 0.5;
        cursor: not-allowed;
        background: rgba(0, 0, 0, 0.2);
    }

    .form-control option {
        background: #1a1a2e;
        color: #ffffff;
    }

    /* Enhanced Button Styles */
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

    .btn-success {
        background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        color: #ffffff;
        width: 100%;
        font-size: 1.1rem;
        padding: 1rem 2rem;
    }

    .btn-success:hover {
        transform: translateY(-3px);
        box-shadow: 0 12px 30px rgba(79, 172, 254, 0.4);
    }

    .btn-success:disabled {
        background: rgba(42, 42, 55, 0.6);
        color: rgba(169, 177, 214, 0.5);
        cursor: not-allowed;
        transform: none;
        box-shadow: none;
    }

    /* Enhanced Status Messages */
    .status-message {
        padding: 1rem 1.5rem;
        border-radius: 0.75rem;
        margin: 1rem 0;
        display: none;
        align-items: center;
        gap: 0.75rem;
        font-weight: 500;
    }

    .status-success {
        background: rgba(79, 172, 254, 0.2);
        border: 1px solid rgba(79, 172, 254, 0.4);
        color: #4facfe;
    }

    .status-error {
        background: rgba(248, 113, 113, 0.2);
        border: 1px solid rgba(248, 113, 113, 0.4);
        color: #f87171;
    }

    .status-loading {
        background: rgba(102, 126, 234, 0.2);
        border: 1px solid rgba(102, 126, 234, 0.4);
        color: #667eea;
    }

    /* Enhanced Loading Spinner */
    .loading-spinner {
        width: 1.5rem;
        height: 1.5rem;
        border: 2px solid rgba(102, 126, 234, 0.3);
        border-top: 2px solid #667eea;
        border-radius: 50%;
        animation: spin 1s linear infinite;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }

    /* Enhanced Grid Layout for Configuration */
    .config-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 1.5rem;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .quiz-main-container {
            padding: 1rem;
            margin: 0.5rem;
        }

        .quiz-header h1 {
            font-size: 2.2rem;
        }

        .quiz-section {
            padding: 1.25rem;
        }

        .config-grid {
            grid-template-columns: 1fr;
        }

        .file-upload-area {
            padding: 1.25rem;
            min-height: 100px;
        }

        .upload-icon-large {
            font-size: 2rem;
        }
    }

    /* Enhanced Custom scrollbar */
    .quiz-main-container::-webkit-scrollbar {
        width: 6px;
    }

    .quiz-main-container::-webkit-scrollbar-track {
        background: rgba(0, 0, 0, 0.2);
        border-radius: 3px;
    }

    .quiz-main-container::-webkit-scrollbar-thumb {
        background: rgba(102, 126, 234, 0.5);
        border-radius: 3px;
    }

    .quiz-main-container::-webkit-scrollbar-thumb:hover {
        background: rgba(102, 126, 234, 0.7);
    }

    /* Animation for page load */
    .quiz-main-container {
        animation: fadeIn 0.6s ease-out;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>

<div class="quiz-main-container">
    <div class="quiz-header">
        <h1><i class="fas fa-brain"></i> AI Quiz Generator</h1>
        <p>Upload your study material, configure your preferences, and let our AI create personalized quiz questions tailored to your learning needs!</p>
    </div>

    <div class="quiz-content">
        <!-- PDF Upload Section -->
        <div class="quiz-section">
            <div class="section-title">
                <div class="section-icon upload-icon">
                    <i class="fas fa-file-pdf"></i>
                </div>
                Upload Study Material
            </div>

            <div class="file-upload-container">
                <div class="file-upload-area" onclick="document.getElementById('pdfFile').click()">
                    <div class="upload-icon-large">
                        <i class="fas fa-cloud-upload-alt"></i>
                    </div>
                    <div class="upload-text">Click here to upload or drag and drop your PDF file</div>
                    <div class="upload-subtext">Maximum file size: 10MB • PDF format only</div>
                </div>

                <input type="file"
                       name="quizFile"
                       id="pdfFile"
                       accept="application/pdf"
                       style="display: none;">

                <div class="file-name-display" id="fileNameDisplay">
                    <i class="fas fa-file-pdf"></i>
                    <span id="fileName"></span>
                    <i class="fas fa-check-circle" style="margin-left: auto; color: #4facfe;"></i>
                </div>
            </div>

            <div class="status-message status-success" id="uploadSuccess">
                <i class="fas fa-check-circle"></i>
                <span>PDF uploaded successfully! You can now configure your quiz settings.</span>
            </div>

            <div class="status-message status-error" id="uploadError">
                <i class="fas fa-exclamation-circle"></i>
                <span>Error uploading PDF. Please try again.</span>
            </div>
        </div>

        <!-- Quiz Configuration Section -->
        <div class="quiz-section">
            <div class="section-title">
                <div class="section-icon config-icon">
                    <i class="fas fa-cog"></i>
                </div>
                Quiz Configuration
            </div>

            <form id="quizForm" method="post" action="GenerateQuizServlet">
                <div class="config-grid">
                    <div class="form-group">
                        <label class="form-label" for="questionCount">
                            <i class="fas fa-question-circle"></i>
                            Number of Questions
                        </label>
                        <select name="questionCount" id="questionCount" class="form-control" required disabled>
                            <% for (int i = 5; i <= 20; i++) { %>
                            <option value="<%= i %>" <%= i == 10 ? "selected" : "" %>><%= i %> Questions</option>
                            <% } %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="timePerQuestion">
                            <i class="fas fa-clock"></i>
                            Time per Question
                        </label>
                        <select name="timePerQuestion" id="timePerQuestion" class="form-control" required disabled>
                            <option value="30">30 seconds</option>
                            <option value="45">45 seconds</option>
                            <option value="60" selected>1 minute</option>
                            <option value="90">1.5 minutes</option>
                            <option value="120">2 minutes</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="difficulty">
                            <i class="fas fa-chart-bar"></i>
                            Difficulty Level
                        </label>
                        <select name="difficulty" id="difficulty" class="form-control" disabled>
                            <option value="easy">📗 Easy</option>
                            <option value="medium" selected>📙 Medium</option>
                            <option value="hard">📕 Hard</option>
                        </select>
                    </div>
                </div>

                <div class="status-message status-loading" id="quizLoading">
                    <div class="loading-spinner"></div>
                    <span>Generating your personalized quiz... Please wait</span>
                </div>

                <div class="status-message status-success" id="quizReady" style="display: none;">
                    <i class="fas fa-check-circle"></i>
                    <span>Quiz generated successfully! You can now launch the quiz dashboard.</span>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-top: 1rem;">
                    <button type="button"
                            class="btn btn-success"
                            id="submitConfig"
                            onclick="submitConfiguration()"
                            disabled>
                        <i class="fas fa-paper-plane"></i>
                        Submit Configuration
                    </button>

                    <button type="button"
                            class="btn btn-success"
                            id="launchQuiz"
                            onclick="launchQuizDashboard()"
                            disabled
                            style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);">
                        <i class="fas fa-rocket"></i>
                        Launch Quiz
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    let pdfUploaded = false;
    let uploadedFile = null;
    let quizWindow = null; // Store reference to quiz window
    let quizGenerated = false; // Track if quiz has been generated
    let quizData = null; // Store generated quiz data

    // File upload handling - Save locally first
    document.getElementById('pdfFile').addEventListener('change', function(e) {
        const file = e.target.files[0];
        const fileName = document.getElementById('fileName');
        const fileDisplay = document.getElementById('fileNameDisplay');

        if (file) {
            // Check if it's a PDF file
            if (file.type !== 'application/pdf') {
                showError('Please upload only PDF files.');
                this.value = ''; // Clear the input
                return;
            }

            // Check file size (10MB limit)
            if (file.size > 10 * 1024 * 1024) {
                showError('File size must be less than 10MB.');
                this.value = ''; // Clear the input
                return;
            }

            // Store file locally in browser memory
            uploadedFile = file;

            // Display file info immediately
            fileName.textContent = file.name;
            fileDisplay.style.display = 'flex';
            pdfUploaded = true;

            // Hide any previous messages and show success
            hideAllMessages();
            document.getElementById('uploadSuccess').style.display = 'flex';

            // Enable quiz configuration immediately
            enableQuizConfiguration();

            console.log('PDF stored locally:', file.name, 'Size:', (file.size / 1024 / 1024).toFixed(2) + 'MB');
        } else {
            fileDisplay.style.display = 'none';
            pdfUploaded = false;
            uploadedFile = null;

            // Disable quiz configuration
            disableQuizConfiguration();
            hideAllMessages();
        }
    });

    // Drag and drop functionality
    const uploadArea = document.querySelector('.file-upload-area');

    ['dragenter', 'dragover', 'dragleave', 'drop'].forEach(eventName => {
        uploadArea.addEventListener(eventName, preventDefaults, false);
    });

    function preventDefaults(e) {
        e.preventDefault();
        e.stopPropagation();
    }

    ['dragenter', 'dragover'].forEach(eventName => {
        uploadArea.addEventListener(eventName, highlight, false);
    });

    ['dragleave', 'drop'].forEach(eventName => {
        uploadArea.addEventListener(eventName, unhighlight, false);
    });

    function highlight(e) {
        uploadArea.classList.add('dragover');
    }

    function unhighlight(e) {
        uploadArea.classList.remove('dragover');
    }

    uploadArea.addEventListener('drop', handleDrop, false);

    function handleDrop(e) {
        const dt = e.dataTransfer;
        const files = dt.files;

        if (files.length > 0) {
            const file = files[0];
            if (file.type === 'application/pdf') {
                // Set the file to input and trigger change event
                const fileInput = document.getElementById('pdfFile');
                const dataTransfer = new DataTransfer();
                dataTransfer.items.add(file);
                fileInput.files = dataTransfer.files;
                fileInput.dispatchEvent(new Event('change'));
            } else {
                showError('Please upload only PDF files.');
            }
        }
    }

    // Hide all status messages
    function hideAllMessages() {
        document.getElementById('uploadSuccess').style.display = 'none';
        document.getElementById('uploadError').style.display = 'none';
        document.getElementById('quizLoading').style.display = 'none';
        document.getElementById('quizReady').style.display = 'none';
    }

    // Show error message
    function showError(message) {
        hideAllMessages();
        const errorMsg = document.getElementById('uploadError');
        errorMsg.querySelector('span').textContent = message;
        errorMsg.style.display = 'flex';
    }

    // Enable quiz configuration after PDF is uploaded
    function enableQuizConfiguration() {
        const controls = ['questionCount', 'timePerQuestion', 'difficulty', 'submitConfig'];
        controls.forEach(id => {
            document.getElementById(id).disabled = false;
        });

        // Keep launch button disabled until quiz is generated
        document.getElementById('launchQuiz').disabled = true;
    }

    // Disable quiz configuration
    function disableQuizConfiguration() {
        const controls = ['questionCount', 'timePerQuestion', 'difficulty', 'submitConfig', 'launchQuiz'];
        controls.forEach(id => {
            document.getElementById(id).disabled = true;
        });
    }

    // Submit configuration and PDF to AI
    function submitConfiguration() {
        if (!pdfUploaded || !uploadedFile) {
            showError("Please upload a PDF file first.");
            return;
        }

        const submitBtn = document.getElementById('submitConfig');
        const launchBtn = document.getElementById('launchQuiz');

        // Show loading state
        hideAllMessages();
        document.getElementById('quizLoading').style.display = 'flex';
        submitBtn.disabled = true;

        // Create FormData with both PDF file and quiz configuration
        const formData = new FormData();
        formData.append('quizFile', uploadedFile);
        formData.append('questionCount', document.getElementById('questionCount').value);
        formData.append('timePerQuestion', document.getElementById('timePerQuestion').value);
        formData.append('difficulty', document.getElementById('difficulty').value);

        console.log('Sending to AI:', {
            file: uploadedFile.name,
            questions: document.getElementById('questionCount').value,
            time: document.getElementById('timePerQuestion').value,
            difficulty: document.getElementById('difficulty').value
        });

        // Send to AI for quiz generation
        fetch('GenerateQuizServlet', {
            method: 'POST',
            body: formData
        })
            .then(response => {
                // First, check if the response is ok (status in the range 200-299)
                if (!response.ok) {
                    // If not ok, we need to read the error message from the body
                    return response.json().then(err => {
                        throw new Error(err.error || `Server error: ${response.status}`);
                    });
                }
                return response.json();
            })
            .then(data => {
                // If the successful response contains an error key, it's a logical error from the AI or servlet
                if (data.error) {
                    throw new Error(data.error);
                }

                // Success - Quiz generated
                hideAllMessages();
                console.log('Quiz generated successfully:', data);

                // Store quiz data
                quizData = data;
                quizGenerated = true;

                // Show success message
                document.getElementById('quizReady').style.display = 'flex';

                // Enable launch button and re-enable submit button
                launchBtn.disabled = false;
                submitBtn.disabled = false;

                console.log('Quiz configuration submitted successfully');
            })
            .catch(error => {
                // Error handling
                console.error('Quiz generation error:', error.message);

                hideAllMessages();
                showError(error.message); // Display the specific error message

                submitBtn.disabled = false;
                quizGenerated = false;
            });
    }

    // Launch Quiz Dashboard in new window
    function launchQuizDashboard() {
        if (!quizGenerated || !quizData) {
            showError("Please submit your configuration first to generate the quiz.");
            return;
        }

        const quizWindowFeatures = 'width=1200,height=900,scrollbars=yes,resizable=yes,toolbar=no,location=no,status=no,menubar=no';

        try {
            // Open quiz window
            quizWindow = window.open('about:blank', 'quizDashboard_' + Date.now(), quizWindowFeatures);

            if (!quizWindow) {
                showError("Please allow popups for this site and try again.");
                return;
            }

            // Set initial loading content
            quizWindow.document.write(`
                <html>
                <head>
                    <title>Loading Quiz Dashboard...</title>
                    <style>
                        body {
                            font-family: Arial, sans-serif;
                            background: linear-gradient(135deg, #0f0f23 0%, #1a1a2e 50%, #16213e 100%);
                            color: white;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            height: 100vh;
                            margin: 0;
                            text-align: center;
                        }
                        .loading-container {
                            max-width: 400px;
                            padding: 2rem;
                        }
                        .spinner {
                            width: 50px;
                            height: 50px;
                            border: 5px solid rgba(102, 126, 234, 0.3);
                            border-top: 5px solid #667eea;
                            border-radius: 50%;
                            animation: spin 1s linear infinite;
                            margin: 0 auto 1rem;
                        }
                        @keyframes spin {
                            0% { transform: rotate(0deg); }
                            100% { transform: rotate(360deg); }
                        }
                        h2 { color: #667eea; margin-bottom: 1rem; }
                        p { color: rgba(255, 255, 255, 0.7); }
                    </style>
                </head>
                <body>
                    <div class="loading-container">
                        <div class="spinner"></div>
                        <h2>🚀 Loading Quiz Dashboard</h2>
                        <p>Preparing your personalized quiz interface...</p>
                        <p><strong>Please don't close this window</strong></p>
                    </div>
                </body>
                </html>
            `);

            // Store quiz data in the quiz window's sessionStorage
            try {
                quizWindow.sessionStorage.setItem('currentQuizData', JSON.stringify(quizData));
            } catch (storageError) {
                console.warn('SessionStorage not available:', storageError);
            }

            // Navigate to the actual quiz dashboard
            setTimeout(() => {
                quizWindow.location.href = 'quizdashboard.jsp';
                quizWindow.focus();
            }, 1000);

            console.log('Quiz dashboard opened successfully');

            // Show success message in main window
            hideAllMessages();
            const successMsg = document.getElementById('uploadSuccess');
            successMsg.querySelector('span').textContent = 'Quiz dashboard launched successfully! Check the new window.';
            successMsg.style.display = 'flex';

        } catch (error) {
            console.error('Error opening quiz window:', error);
            showError("Unable to open quiz window. Please check your browser's popup settings.");
        }
    }

    // Function to check if quiz window is still open (optional - for cleanup)
    function checkQuizWindow() {
        if (quizWindow && quizWindow.closed) {
            console.log('Quiz window was closed by user');
            quizWindow = null;
        }
    }

    // Check quiz window status periodically (optional)
    setInterval(checkQuizWindow, 2000);

    // Reset form after successful quiz launch (optional)
    function resetForm() {
        document.getElementById('questionCount').value = '10';
        document.getElementById('timePerQuestion').value = '60';
        document.getElementById('difficulty').value = 'medium';
        hideAllMessages();
    }

    // Initialize page
    document.addEventListener('DOMContentLoaded', function() {
        // Ensure all configuration options are disabled initially
        disableQuizConfiguration();

        // Request popup permission on page load (optional)
        if (window.navigator && window.navigator.permissions) {
            navigator.permissions.query({name: 'popup'}).then(function(result) {
                console.log('Popup permission status:', result.state);
            }).catch(function(err) {
                console.log('Popup permission check not supported:', err);
            });
        }
    });

    // Handle page unload - close quiz window if still open
    window.addEventListener('beforeunload', function() {
        if (quizWindow && !quizWindow.closed) {
            // Don't close automatically - let user keep the quiz open
            console.log('Main page closing, quiz window remains open');
        }
    });
</script>

<!-- FontAwesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
