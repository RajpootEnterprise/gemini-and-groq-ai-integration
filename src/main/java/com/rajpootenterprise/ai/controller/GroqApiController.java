package com.rajpootenterprise.ai.controller;

import org.springframework.ai.chat.model.ChatModel;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RequestMapping("/api/groq")
@RestController
public class GroqApiController {

    private final ChatModel groqChatModel;

    // Use @Qualifier to explicitly request the OpenAI/Groq bean auto-configured by Spring AI
    public GroqApiController(@Qualifier("openAiChatModel") ChatModel groqChatModel) {
        this.groqChatModel = groqChatModel;
    }

    @GetMapping("/search")
    public String askGroq(@RequestParam(value = "message", defaultValue = "Hello Llama!") String message) {
        return groqChatModel.call(message);
    }
}
