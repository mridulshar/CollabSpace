package org.workspace.Servlets; // Your package name

import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.Base64;

@WebServlet("/GenerateQuizServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
        maxFileSize = 1024 * 1024 * 10,      // 10 MB
        maxRequestSize = 1024 * 1024 * 15    // 15 MB
)
public class GenerateQuizServlet extends HttpServlet {

    // --- IMPORTANT ---
    // Paste your API key from Google AI Studio here.
    private static final String API_KEY = "AIzaSyDrHdPCS7cECI71-DgijvUXsCN2uL5GK1A"; // PASTE YOUR KEY HERE
    private static final String GEMINI_API_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash-latest:generateContent?key=" + API_KEY;

    private static final HttpClient httpClient = HttpClient.newHttpClient();
    private static final Gson gson = new Gson();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try (PrintWriter out = response.getWriter()) {
            // --- Improved API Key Check ---
            if (API_KEY == null || API_KEY.trim().isEmpty() || "YOUR_API_KEY_HERE".equals(API_KEY)) {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.print("{\"error\": \"API Key is not set in the servlet. Please add your Google AI API key.\"}");
                return;
            }

            // 1. Get user configuration
            int questionCount = Integer.parseInt(request.getParameter("questionCount"));
            int timePerQuestion = Integer.parseInt(request.getParameter("timePerQuestion"));
            String difficulty = request.getParameter("difficulty");

            // 2. Get the uploaded PDF file
            Part filePart = request.getPart("quizFile");
            if (filePart == null || filePart.getSize() == 0) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"error\": \"No PDF file was uploaded.\"}");
                return;
            }

            // 3. Convert PDF to Base64 for the API call
            String base64Pdf = encodeFileToBase64(filePart.getInputStream());

            // 4. Create the prompt and JSON payload for the Gemini API
            String jsonPayload = createGeminiPayload(base64Pdf, questionCount, timePerQuestion, difficulty);

            // 5. Call the real Gemini AI API
            HttpRequest apiRequest = HttpRequest.newBuilder()
                    .uri(URI.create(GEMINI_API_URL))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(jsonPayload))
                    .build();

            HttpResponse<String> apiResponse = httpClient.send(apiRequest, HttpResponse.BodyHandlers.ofString());

            // 6. Process the AI's response and send it to the browser
            if (apiResponse.statusCode() == 200) {
                String extractedJson = extractJsonFromApiResponse(apiResponse.body());
                // Check if the extracted content itself is an error message from our parser
                if (extractedJson.contains("\"error\"")) {
                    response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                }
                out.print(extractedJson);
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                System.err.println("API Error Response: " + apiResponse.body()); // Log error for debugging
                out.print("{\"error\": \"Failed to get a valid response from the AI model. Status: " + apiResponse.statusCode() + "\"}");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"error\": \"An unexpected server error occurred: " + e.getMessage() + "\"}");
            }
        }
    }

    /**
     * Encodes the content of an InputStream into a Base64 string.
     */
    private String encodeFileToBase64(InputStream inputStream) throws IOException {
        byte[] fileBytes = inputStream.readAllBytes();
        return Base64.getEncoder().encodeToString(fileBytes);
    }

    /**
     * Creates the JSON payload string required by the Google Gemini API.
     */
    private String createGeminiPayload(String base64Pdf, int questionCount, int timePerQuestion, String difficulty) {
        // --- IMPROVED PROMPT ---
        // This new prompt is more detailed to improve the accuracy of the AI's answers.
        String prompt = "You are a meticulous and highly accurate quiz creator. Your primary goal is to generate factually correct questions based ONLY on the provided PDF content. " +
                "Follow these instructions with extreme precision:\n" +
                "1. Generate exactly " + questionCount + " questions.\n" +
                "2. The difficulty for all questions must be '" + difficulty + "'.\n" +
                "3. Each question must have exactly 4 options. The incorrect options (distractors) should be plausible but clearly wrong according to the PDF.\n" +
                "4. CRITICAL: Double-check that the 'correctAnswer' index points to an answer that is verifiably true from the text in the PDF.\n" +
                "5. Provide a brief, fact-based explanation for why the correct answer is right, citing information from the PDF.\n" +
                "6. Your entire response MUST be a single, valid JSON object and nothing else. Do not include any text before or after the JSON object. Do not wrap it in markdown backticks.\n" +
                "7. The JSON object must match this exact structure: " +
                "{\"questions\":[{\"id\":number,\"question\":\"text\",\"options\":[\"A\",\"B\",\"C\",\"D\"],\"correctAnswer\":number,\"difficulty\":\"" + difficulty + "\",\"explanation\":\"text\"}]," +
                "\"config\":{\"totalQuestions\":" + questionCount + ",\"timePerQuestion\":" + timePerQuestion + ",\"difficulty\":\"" + difficulty + "\"}}";

        // Building the JSON structure using a Map and then converting with Gson
        var payload = new java.util.HashMap<String, Object>();
        var contents = new java.util.ArrayList<Object>();
        var parts = new java.util.ArrayList<Object>();

        var textPart = new java.util.HashMap<String, String>();
        textPart.put("text", prompt);
        parts.add(textPart);

        var filePart = new java.util.HashMap<String, Object>();
        var inlineData = new java.util.HashMap<String, String>();
        inlineData.put("mime_type", "application/pdf");
        inlineData.put("data", base64Pdf);
        filePart.put("inline_data", inlineData);
        parts.add(filePart);

        var contentItem = new java.util.HashMap<String, Object>();
        contentItem.put("parts", parts);
        contents.add(contentItem);

        payload.put("contents", contents);

        return gson.toJson(payload);
    }

    /**
     * Extracts the clean JSON content from the Gemini API's full response.
     * This version is more robust against extra text outside the main JSON object.
     */
    private String extractJsonFromApiResponse(String apiResponseBody) {
        try {
            // The AI's response is nested. We need to parse it to get the actual quiz JSON.
            var responseMap = gson.fromJson(apiResponseBody, java.util.Map.class);
            var candidates = (java.util.List<java.util.Map<String, Object>>) responseMap.get("candidates");
            if (candidates == null || candidates.isEmpty()) {
                // This can happen if the prompt was blocked for safety reasons.
                System.err.println("API response is missing 'candidates'. Full response: " + apiResponseBody);
                return "{\"error\":\"The AI response was empty or blocked, possibly due to safety filters.\"}";
            }
            var content = (java.util.Map<String, Object>) candidates.get(0).get("content");
            var parts = (java.util.List<java.util.Map<String, String>>) content.get("parts");
            String rawText = parts.get(0).get("text");

            // --- START: ROBUST JSON EXTRACTION ---
            // Clean up markdown backticks if they exist
            if (rawText.startsWith("```json")) {
                rawText = rawText.substring(7, rawText.length() - 3).trim();
            } else if (rawText.startsWith("```")) {
                rawText = rawText.substring(3, rawText.length() - 3).trim();
            }

            // Find the first '{' and the last '}' to isolate the main JSON object
            int firstBrace = rawText.indexOf('{');
            int lastBrace = rawText.lastIndexOf('}');
            if (firstBrace != -1 && lastBrace > firstBrace) {
                return rawText.substring(firstBrace, lastBrace + 1);
            }
            // --- END: ROBUST JSON EXTRACTION ---

            // If we couldn't find a valid JSON object, return the raw text for debugging.
            return rawText;

        } catch (Exception e) {
            System.err.println("Error parsing AI response structure: " + e.getMessage());
            System.err.println("Full AI response body: " + apiResponseBody);
            // Return a structured error if parsing fails
            return "{\"error\":\"Could not parse the JSON response from the AI. The structure might have been invalid.\"}";
        }
    }
}
