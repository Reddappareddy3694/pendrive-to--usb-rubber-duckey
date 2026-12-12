Option Explicit

Dim shell
Dim fso
Dim scriptFolder

Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

' Run the directory listing from the folder containing this script.
scriptFolder = fso.GetParentFolderName(WScript.ScriptFullName)
shell.CurrentDirectory = scriptFolder

' Open a maximized Command Prompt, set green text, and list files.
' /k keeps the window open after DIR finishes.
shell.Run "cmd.exe /k ""color a & dir /s""", 3, False

Set fso = Nothing
Set shell = Nothing
