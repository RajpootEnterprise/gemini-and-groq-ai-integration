# Gemini and Groq AI Integration

A Spring Boot application that integrates both **Google Gemini** and **Groq AI** into a single local web interface, allowing you to switch between models with low latency and customize HTML pages according to your mood.

## Tech Stack
- **Backend:** Java, Spring Boot, Maven
- **Frontend:** HTML, CSS, JavaScript
- **AI Providers:** Google Gemini API, Groq API

## Getting Started

### Prerequisites
- Java 17+
- Maven (or use the included `mvnw` / `mvnw.cmd` wrapper)
- API keys for Google Gemini and Groq

### Run Locally
1. Clone the repository:
   ```bash
   git clone https://github.com/RajpootEnterprise/gemini-and-groq-ai-integration.git
   cd gemini-and-groq-ai-integration
   ```
2. Configure your API keys in `src/main/resources/application.properties` (or environment variables).
3. Run the application:
   - **Windows:** Double-click `launch.bat` (or see `README-WINDOWS.txt`)
   - **Maven:**
     ```bash
     ./mvnw spring-boot:run
     ```
4. Open `http://localhost:8080` in your browser.