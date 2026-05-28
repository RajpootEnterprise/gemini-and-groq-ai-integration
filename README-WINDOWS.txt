================================================
  AI Assistant - Windows Setup Guide
  Rajpoot Enterprise | Groq + Google Gemini
================================================

REQUIREMENTS
------------
- Windows 10 or 11
- Java 21 (JDK or JRE)
  Download: https://adoptium.net/temurin/releases/?version=21
  (Choose: Windows | x64 | JRE | .msi)

FIRST-TIME SETUP
----------------
1. Install Java 21 from the link above (if not already installed).

2. Double-click  build.bat
   - This downloads dependencies and builds the app.
   - Takes ~1-2 minutes on the first run.
   - You will see "BUILD SUCCESSFUL" when done.

3. (Optional) Set your API keys in:
     src\main\resources\application.properties
   Then run build.bat again after changing keys.

RUNNING THE APP
---------------
Option A – Silent (recommended):
  Double-click  launch.vbs
  → App starts in the background, browser opens automatically.

Option B – With console window (for debugging):
  Double-click  launch.bat
  → App starts with a visible log window.

STOPPING THE APP
----------------
Double-click  stop.bat
  OR close the browser and run stop.bat.

If you used launch.bat, just press Ctrl+C in the console window.

FILE STRUCTURE
--------------
  build.bat         → Build the application (run once)
  launch.vbs        → Start silently (no terminal) ← recommended
  launch.bat        → Start with console window
  stop.bat          → Stop the running application
  pom.xml           → Maven build configuration
  src\              → Java source code
  target\           → Built JAR (created after build.bat)

CREATING A DESKTOP SHORTCUT
----------------------------
1. Right-click  launch.vbs  → Send to → Desktop (create shortcut)
2. Right-click the shortcut → Properties → Change Icon
   (optional: set a custom icon)

TROUBLESHOOTING
---------------
Q: Browser does not open automatically?
A: Manually go to http://localhost:8089

Q: "Java not found" error?
A: Install Java 21 and make sure to check "Add to PATH" during install.
   Then restart your PC and try again.

Q: Port 8089 already in use?
A: Run stop.bat, or change the port in:
   src\main\resources\application.properties
   → server.port=8090 (then rebuild)

Q: Build fails?
A: Make sure you have an internet connection (Maven downloads dependencies).

API KEYS
--------
Your API keys are stored in:
  src\main\resources\application.properties

Keep this file private. Do NOT share or commit it to GitHub.
