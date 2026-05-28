' AI Assistant - Windows Launcher
' Double-click this file to start the app silently (no terminal window)

Dim WshShell, strPath, strJava, strJar

Set WshShell = CreateObject("WScript.Shell")

' Get the folder where this script lives
strPath = CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName)

strJar  = strPath & "\target\ai-assistant.jar"
strJava = "javaw"   ' javaw = runs without a console window

' Check if the JAR has been built
If Not CreateObject("Scripting.FileSystemObject").FileExists(strJar) Then
    MsgBox "AI Assistant has not been built yet." & vbCrLf & vbCrLf & _
           "Please run  build.bat  first, then try again.", _
           vbExclamation, "AI Assistant"
    WScript.Quit
End If

' Check if already running on port 8089
Dim objHTTP
Set objHTTP = CreateObject("MSXML2.XMLHTTP")
On Error Resume Next
objHTTP.Open "GET", "http://localhost:8089", False
objHTTP.Send
If Err.Number = 0 And objHTTP.Status = 200 Then
    ' Already running - just open the browser
    WshShell.Run "cmd /c start http://localhost:8089", 0, False
    WScript.Quit
End If
On Error GoTo 0

' Start the Spring Boot app in background (no window)
WshShell.Run strJava & " -jar """ & strJar & """", 0, False

' Wait a few seconds for the server to start, then open browser
WScript.Sleep 5000
WshShell.Run "cmd /c start http://localhost:8089", 0, False

MsgBox "AI Assistant is starting..." & vbCrLf & vbCrLf & _
       "Your browser will open at http://localhost:8089" & vbCrLf & vbCrLf & _
       "To stop the app, run  stop.bat", _
       vbInformation, "AI Assistant"
