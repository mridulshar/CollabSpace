<%--
  File: Notes.jsp
  Description: A styled notes-taking page with auto-save and PDF download functionality.
--%>
<%
    // Pass the username to the JavaScript code for user-specific storage.
    String usernameForJs = (String) session.getAttribute("username");
%>
<%-- Include the jsPDF library for PDF generation --%>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>

<style>
    .notes-wrapper {
        display: flex;
        flex-direction: column;
        height: 100%;
        width: 100%;
        box-sizing: border-box;
        background-color: #1a1b26;
        gap: 20px;
    }

    .notes-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 0 10px;
    }

    .notes-header h2 {
        margin: 0;
        color: #c0caf5;
        font-size: 1.8rem;
        font-weight: 600;
    }

    #notes-area {
        flex-grow: 1; /* Takes up all available vertical space */
        padding: 20px;
        border-radius: 12px;
        border: 1px solid #3b4261;
        resize: none; /* Disable manual resizing */
        font-size: 1rem;
        line-height: 1.6;
        background-color: #24283b;
        color: #a9b1d6;
        font-family: inherit;
        transition: border-color 0.3s ease;
    }

    #notes-area:focus {
        outline: none;
        border-color: #7aa2f7;
    }

    .notes-controls {
        display: flex;
        justify-content: flex-end; /* Align buttons to the right */
        gap: 15px;
    }

    .note-btn {
        padding: 12px 25px;
        font-size: 1rem;
        font-weight: 600;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    #downloadBtn {
        background: linear-gradient(90deg, #56b6c2, #4b9baf);
        color: #ffffff;
    }
    #downloadBtn:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(86, 182, 194, 0.3);
    }

    #clearBtn {
        background-color: #412a32;
        color: #f7768e;
    }
    #clearBtn:hover {
        background-color: #5c3c45;
        color: #ffffff;
    }

</style>

<div class="notes-wrapper">
    <div class="notes-header">
        <h2>My Study Notes</h2>
    </div>

    <textarea id="notes-area" placeholder="Paste AI answers or write your notes here... Your text is saved automatically."></textarea>

    <div class="notes-controls">
        <button id="clearBtn" class="note-btn">Clear Notes</button>
        <button id="downloadBtn" class="note-btn">Download as PDF</button>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', () => {
        // --- DOM Element References ---
        const notesArea = document.getElementById('notes-area');
        const downloadBtn = document.getElementById('downloadBtn');
        const clearBtn = document.getElementById('clearBtn');

        // --- Get Username from JSP for unique storage key ---
        const loggedInUser = "<%= usernameForJs %>";
        const storageKey = 'studyNotes_' + loggedInUser;

        /**
         * Saves the current content of the textarea to localStorage.
         */
        function saveNotes() {
            localStorage.setItem(storageKey, notesArea.value);
        }

        /**
         * Loads notes from localStorage into the textarea.
         */
        function loadNotes() {
            const savedNotes = localStorage.getItem(storageKey);
            if (savedNotes) {
                notesArea.value = savedNotes;
            }
        }

        /**
         * Handles the PDF download functionality.
         */
        function downloadPDF() {
            // Ensure the jsPDF library is loaded
            if (typeof window.jspdf === 'undefined') {
                console.error("jsPDF library is not loaded.");
                return;
            }
            const { jsPDF } = window.jspdf;
            const doc = new jsPDF();

            const text = notesArea.value;

            // Check if there is any text to download
            if (!text.trim()) {
                // You can replace this with a more elegant modal or notification
                console.warn("No notes to download!");
                return;
            }

            // Set document properties
            doc.setFontSize(12);
            const pageHeight = doc.internal.pageSize.height;
            const margin = 15;
            let y = margin; // Vertical position for the text

            // Split text into lines that fit the PDF width
            const lines = doc.splitTextToSize(text, doc.internal.pageSize.width - margin * 2);

            lines.forEach(line => {
                // Add a new page if the next line exceeds the page height
                if (y > pageHeight - margin) {
                    doc.addPage();
                    y = margin; // Reset y position for the new page
                }
                doc.text(line, margin, y);
                y += 7; // Move down for the next line (adjust line height as needed)
            });

            doc.save("MyStudyNotes.pdf");
        }

        /**
         * Clears the textarea and the saved notes from storage.
         */
        function clearNotes() {
            // A simple confirmation before deleting notes
            if (confirm("Are you sure you want to clear all notes? This cannot be undone.")) {
                notesArea.value = '';
                saveNotes(); // Save the empty state
            }
        }

        // --- Event Listeners ---
        downloadBtn.addEventListener('click', downloadPDF);
        clearBtn.addEventListener('click', clearNotes);

        // Auto-save notes whenever the user types
        notesArea.addEventListener('input', saveNotes);

        // --- Initial Setup ---
        loadNotes(); // Load any saved notes when the page is ready
    });
</script>
