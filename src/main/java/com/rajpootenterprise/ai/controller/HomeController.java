package com.rajpootenterprise.ai.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @GetMapping("/")
    public String index() {
        return "index";  // This will serve src/main/resources/templates/index.html
    }

    @GetMapping("/home")
    public String home() {
        return "index";
    }

    @GetMapping("/groq")
    public String groq() {
        return "groq";
    }

    @GetMapping("gemini")
    public String gemini() {
        return "gemini";
    }
}