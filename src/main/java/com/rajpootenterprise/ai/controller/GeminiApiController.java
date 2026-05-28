package com.rajpootenterprise.ai.controller;

import org.springframework.ai.chat.model.ChatModel;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.web.bind.annotation.*;
import java.util.Map;

@RestController
@RequestMapping("/api/gemini")
@CrossOrigin(origins = "*")
public class GeminiApiController {

    private final ChatModel chatModel;

    // Fixed: Added the specific Google qualifier here
    public GeminiApiController(@Qualifier("googleGenAiChatModel") ChatModel chatModel) {
        this.chatModel = chatModel;
    }

    @PostMapping("/search")
    public Map<String, String> searchGemini(@RequestBody Map<String, String> request) {
        String query = request.get("query");

        if (query == null || query.trim().isEmpty()) {
            return Map.of("error", "Query cannot be empty");
        }

        try {
            String response = chatModel.call(query);
            return Map.of("result", response);
        } catch (Exception e) {
            return Map.of("error", "Error communicating with Gemini: " + e.getMessage());
        }
    }
}
