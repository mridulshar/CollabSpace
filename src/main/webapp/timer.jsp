<%--
  File: timer.jsp
  Description: An enhanced, visually appealing countdown timer with a progress circle.
--%>
<style>
    .timer-wrapper {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        height: 100%;
        width: 100%;
        padding: 20px;
        box-sizing: border-box;
        text-align: center;
        gap: 30px;
    }

    /* Container for the timer display and the SVG progress circle */
    .timer-display-container {
        width: 320px;
        height: 320px;
        position: relative;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    #timerDisplay {
        font-family: 'Courier New', Courier, monospace;
        font-size: 3.5rem;
        font-weight: 600;
        color: #c0caf5;
        letter-spacing: 4px;
        text-shadow: 0 0 10px rgba(122, 162, 247, 0.3);
        position: relative; /* To ensure it's on top of the circle */
        z-index: 2;
        transition: color 0.5s ease;
    }

    /* SVG for the progress circle */
    .progress-ring {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        transform: rotate(-90deg); /* Start the circle from the top */
    }

    .progress-ring__circle {
        transition: stroke-dashoffset 0.5s, stroke 0.5s ease;
        stroke-width: 12px;
        fill: transparent;
    }

    .progress-ring__background {
        stroke: #2a2a37; /* The background track of the circle */
    }

    .progress-ring__progress {
        stroke: #7aa2f7; /* The color of the progress part of the circle */
        stroke-linecap: round; /* Rounded ends for the progress line */
    }

    /* Style for the progress circle when timer is finished */
    .timer-finished .progress-ring__progress {
        stroke: #f7768e; /* Red color for finished state */
    }

    /* Animation for when the timer finishes */
    .timer-finished #timerDisplay {
        animation: pulse-text 1.5s infinite ease-in-out;
    }

    @keyframes pulse-text {
        50% { color: #f7768e; }
    }

    /* Container for the control buttons */
    .timer-controls {
        display: flex;
        gap: 20px;
    }

    .timer-btn {
        width: 100px;
        padding: 14px 0;
        font-size: 1.1rem;
        font-weight: 600;
        border: none;
        border-radius: 50px;
        cursor: pointer;
        transition: all 0.3s ease;
        background-color: #24283b;
        color: #a9b1d6;
        border: 1px solid #3b4261;
    }

    .timer-btn:hover:not(:disabled) {
        border-color: #7aa2f7;
        color: #ffffff;
        transform: translateY(-3px);
        box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    }

    .timer-btn:disabled {
        opacity: 0.5;
        cursor: not-allowed;
    }

    #startBtn {
        background: linear-gradient(90deg, #3d59a1, #5675c9);
        color: #ffffff;
        border: none;
    }
    #startBtn:hover:not(:disabled) { box-shadow: 0 5px 15px rgba(61, 89, 161, 0.4); }

    /* Distinct style for the Pause button */
    #pauseBtn {
        background: linear-gradient(90deg, #e0af68, #d5a05a);
        color: #1a1b26;
        font-weight: 700;
        border: none;
    }
    #pauseBtn:hover:not(:disabled) { box-shadow: 0 5px 15px rgba(224, 175, 104, 0.4); }


    .hidden { display: none !important; }

    /* Settings area for inputs and sound */
    .timer-settings {
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 20px;
        padding: 25px;
        background-color: #16161e;
        border-radius: 16px;
        width: 100%;
        max-width: 500px;
    }

    .timer-inputs { display: flex; gap: 10px; align-items: center; }
    .timer-inputs input { width: 60px; padding: 10px; font-size: 1.2rem; text-align: center; background-color: #24283b; border: 1px solid #3b4261; border-radius: 8px; color: #c0caf5; -moz-appearance: textfield; }
    .timer-inputs input::-webkit-outer-spin-button,
    .timer-inputs input::-webkit-inner-spin-button { -webkit-appearance: none; margin: 0; }
    .timer-inputs input:focus { outline: none; border-color: #7aa2f7; }
    .timer-inputs span { font-size: 1.2rem; color: #787c99; }

    .sound-selector { display: flex; align-items: center; gap: 15px; }
    .sound-selector label { font-size: 1rem; font-weight: 500; color: #a9b1d6; }
    .sound-selector select { padding: 8px 12px; background-color: #24283b; border: 1px solid #3b4261; border-radius: 8px; color: #c0caf5; font-size: 1rem; cursor: pointer; }
    .sound-selector select:focus { outline: none; border-color: #7aa2f7; }
</style>

<div class="timer-wrapper">
    <!-- Timer Display with SVG Progress Circle -->
    <div class="timer-display-container" id="timerDisplayContainer">
        <svg class="progress-ring" viewBox="0 0 120 120">
            <circle class="progress-ring__circle progress-ring__background" cx="60" cy="60" r="54"/>
            <circle id="progressCircle" class="progress-ring__circle progress-ring__progress" cx="60" cy="60" r="54"/>
        </svg>
        <h1 id="timerDisplay">00:00:00</h1>
    </div>

    <!-- Timer Controls -->
    <div class="timer-controls">
        <button id="startBtn" class="timer-btn">Start</button>
        <button id="pauseBtn" class="timer-btn hidden">Pause</button>
        <button id="resetBtn" class="timer-btn">Reset</button>
    </div>

    <!-- Timer Settings -->
    <div class="timer-settings">
        <div class="timer-inputs">
            <input type="number" id="hoursInput" min="0" max="99" value="0" title="Hours">
            <span>:</span>
            <input type="number" id="minutesInput" min="0" max="59" value="0" title="Minutes">
            <span>:</span>
            <input type="number" id="secondsInput" min="0" max="59" value="0" title="Seconds">
        </div>
        <div class="sound-selector">
            <label for="alarmSound">Alarm Sound</label>
            <select id="alarmSound">
                <option value="digitalSound" selected>Digital</option>
                <option value="bellSound">Bell</option>
                <option value="beepSound">Beep</option>
            </select>
        </div>
    </div>
</div>

<!-- Hidden Audio Elements for Alarm Sounds -->
<audio id="digitalSound" preload="auto" src="data:audio/mp3;base64,SUQzBAAAAAAAI1RTU0UAAAAPAAADTGF2ZjU3LjU2LjEwMAAAAAAAAAAAAAAA//OEAAAAAAAAAAAAAAAAAAAAAAAASW5mbwAAAA8AAAAEAAABIADAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDV1dXV1dXV1dXV1dXV1dXV1dXV1dXV1dXV6urq6urq6urq6urq6urq6urq6urq6urq////////////////////////////////8AAAAATGF2YzU3LjU2AAAAAAAAAAAAAAAAJAAAAAAAAAAAASDs93//4xEcAAANIAAAAeAAADlYgBAbgAAB1YgAABAAAADgAAABUAAAANAABQSU5HAAAAHwAAAFoAAABsAAAAZAAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZg.gAAA"></audio>
<audio id="bellSound" preload="auto" src="data:audio/mp3;base64,SUQzBAAAAAAAI1RTU0UAAAAPAAADTGF2ZjU3LjU2LjEwMAAAAAAAAAAAAAAA//OEAAAAAAAAAAAAAAAAAAAAAAAASW5mbwAAAA8AAAAEAAABIADAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDV1dXV1dXV1dXV1dXV1dXV1dXV1dXV1dXV6urq6urq6urq6urq6urq6urq6urq6urq////////////////////////////////8AAAAATGF2YzU3LjU2AAAAAAAAAAAAAAAAJAAAAAAAAAAAASDs93//4xEcAAANIAAAAeAAADlYgBAbgAAB1YgAABAAAADgAAABUAAAANAABQSU5HAAAAHwAAAFoAAABsAAAAZAAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZgAAAEgAAABYAAAAZgAAAEAAAAAoAAAAZg.gAAA"></audio>
<audio id="beepSound" preload="auto" src="data:audio/wav;base64,UklGRl9vT19XQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YU9vT19AAAAA//8CAP/+///+/f/+/gD/APgA+wD5APYA9ADxAPAA7gDsAOsA6ADnAOYA4gDhAN8A3ADZANMA0gDSANAAzQDMAMsAywDJAI4AiwCJAIsAiQCHAIUAhQCCAIQAgwCDAIIAgf+B/4H/gf+B/4H/gf+A/3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/9//3//f/gAAA"></script>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            // --- DOM Element References ---
            const timerDisplay = document.getElementById('timerDisplay');
            const timerDisplayContainer = document.getElementById('timerDisplayContainer');
            const progressCircle = document.getElementById('progressCircle');
            const hoursInput = document.getElementById('hoursInput');
            const minutesInput = document.getElementById('minutesInput');
            const secondsInput = document.getElementById('secondsInput');
            const startBtn = document.getElementById('startBtn');
            const pauseBtn = document.getElementById('pauseBtn');
            const resetBtn = document.getElementById('resetBtn');
            const alarmSoundSelect = document.getElementById('alarmSound');

            // --- Timer State & SVG Circle Variables ---
            let timerInterval = null;
            let totalSecondsSet = 0;
            let remainingSeconds = 0;
            let isPaused = false; // To track if the timer is paused
            let isAudioUnlocked = false; // To track if audio has been initiated by user
            const radius = progressCircle.r.baseVal.value;
            const circumference = 2 * Math.PI * radius;

            /**
             * Set up the initial state of the SVG progress circle.
             */
            function setupProgressCircle() {
                progressCircle.style.strokeDasharray = circumference;
                progressCircle.style.strokeDashoffset = circumference;
            }

            /**
             * Updates the SVG circle's progress based on remaining time.
             */
            function setProgress(percent) {
                if (isNaN(percent) || percent < 0) {
                    percent = 0;
                }
                if (percent > 100) {
                    percent = 100;
                }
                const offset = circumference - (percent / 100) * circumference;
                progressCircle.style.strokeDashoffset = offset;
            }

            /**
             * Updates the timer display (e.g., 01:25:05) from a total number of seconds.
             */
            function updateDisplay(seconds) {
                const h = Math.floor(seconds / 3600);
                const m = Math.floor((seconds % 3600) / 60);
                const s = seconds % 60;
                timerDisplay.textContent =
                    String(h).padStart(2, '0') + ':' + String(m).padStart(2, '0') + ':' + String(s).padStart(2, '0');
            }

            /**
             * Reads the input fields, calculates total seconds, and sets the display.
             */
            function setTimerFromInputs() {
                const hours = parseInt(hoursInput.value) || 0;
                const minutes = parseInt(minutesInput.value) || 0;
                const seconds = parseInt(secondsInput.value) || 0;

                totalSecondsSet = (hours * 3600) + (minutes * 60) + seconds;
                remainingSeconds = totalSecondsSet;

                updateDisplay(remainingSeconds);
                // Set progress to full if there's time, otherwise empty
                setProgress(totalSecondsSet > 0 ? 100 : 0);
            }

            /**
             * FIX: Unlocks audio context on first user interaction to allow sound to play.
             */
            function unlockAudio() {
                if (!isAudioUnlocked) {
                    const sound = new Audio(); // Create a dummy audio object
                    sound.play().catch(() => {}); // Play and immediately ignore any errors
                    isAudioUnlocked = true;
                }
            }

            /**
             * Starts or resumes the countdown.
             */
            function startTimer() {
                unlockAudio(); // Ensure audio is unlocked on first start click

                // FIX: Only set from inputs if it's not paused. This prevents resetting on resume.
                if (!isPaused) {
                    setTimerFromInputs();
                }

                if (remainingSeconds > 0) {
                    isPaused = false;
                    hoursInput.disabled = true;
                    minutesInput.disabled = true;
                    secondsInput.disabled = true;
                    startBtn.classList.add('hidden');
                    pauseBtn.classList.remove('hidden');
                    timerDisplayContainer.classList.remove('timer-finished');
                    timerInterval = setInterval(countdown, 1000);
                }
            }

            /**
             * The function that runs every second to count down.
             */
            function countdown() {
                remainingSeconds--;
                updateDisplay(remainingSeconds);
                setProgress((remainingSeconds / totalSecondsSet) * 100);

                if (remainingSeconds <= 0) {
                    clearInterval(timerInterval);
                    timerInterval = null;
                    isPaused = false;

                    // FIX: Ensure audio element is loaded before playing
                    const alarm = document.getElementById(alarmSoundSelect.value);
                    if (alarm) {
                        alarm.currentTime = 0; // Rewind to start
                        alarm.play();
                    }

                    timerDisplayContainer.classList.add('timer-finished');

                    pauseBtn.classList.add('hidden');
                    startBtn.classList.remove('hidden');
                    hoursInput.disabled = false;
                    minutesInput.disabled = false;
                    secondsInput.disabled = false;
                }
            }

            /**
             * Pauses the timer.
             */
            function pauseTimer() {
                clearInterval(timerInterval);
                timerInterval = null;
                isPaused = true; // FIX: Set paused state to true
                pauseBtn.classList.add('hidden');
                startBtn.classList.remove('hidden');
            }

            /**
             * Stops and resets the timer to the last value set by the user.
             */
            function resetTimer() {
                clearInterval(timerInterval);
                timerInterval = null;
                isPaused = false;

                // Re-read the inputs to set the timer
                setTimerFromInputs();

                pauseBtn.classList.add('hidden');
                startBtn.classList.remove('hidden');
                timerDisplayContainer.classList.remove('timer-finished');

                hoursInput.disabled = false;
                minutesInput.disabled = false;
                secondsInput.disabled = false;
            }

            // --- Event Listeners ---
            startBtn.addEventListener('click', startTimer);
            pauseBtn.addEventListener('click', pauseTimer);
            resetBtn.addEventListener('click', resetTimer);

            const updateFromInputsOnChange = () => {
                if (timerInterval === null) { // Only update if timer is not running
                    setTimerFromInputs();
                }
            };
            hoursInput.addEventListener('change', updateFromInputsOnChange);
            minutesInput.addEventListener('change', updateFromInputsOnChange);
            secondsInput.addEventListener('change', updateFromInputsOnChange);

            // --- Initial Call ---
            setupProgressCircle();
            setTimerFromInputs(); // Set initial display to 00:00:00
        });
    </script>
