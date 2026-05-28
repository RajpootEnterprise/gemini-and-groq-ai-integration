package com.rajpootenterprise.ai;

import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.stereotype.Component;

import java.awt.Desktop;
import java.net.URI;

@Component
public class BrowserLauncher {

    private static final String APP_URL = "http://localhost:8089";

    @EventListener(ApplicationReadyEvent.class)
    public void openBrowser() {
        try {
            String os = System.getProperty("os.name").toLowerCase();

            if (os.contains("win")) {
                // Windows: use rundll32 for reliable browser opening
                Runtime.getRuntime().exec(new String[]{"rundll32", "url.dll,FileProtocolHandler", APP_URL});

            } else if (Desktop.isDesktopSupported() && Desktop.getDesktop().isSupported(Desktop.Action.BROWSE)) {
                // macOS / Linux fallback
                Desktop.getDesktop().browse(new URI(APP_URL));

            } else {
                System.out.println("==========================================");
                System.out.println("  AI Assistant is ready!");
                System.out.println("  Open your browser and go to: " + APP_URL);
                System.out.println("==========================================");
            }

        } catch (Exception e) {
            System.out.println("Could not open browser automatically.");
            System.out.println("Please open: " + APP_URL);
        }
    }
}
